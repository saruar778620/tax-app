import 'dart:typed_data';

import 'package:cross_file/cross_file.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package/share_plus/share_plus.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../services/documents_service.dart';

class PdfEditorController extends GetxController {
  final DocumentsService _service = Get.find<DocumentsService>();
  PdfViewerController viewerController = PdfViewerController();
  final List<_UndoAction> _undoActions = [];

  String documentId = '';
  String documentName = 'Document.pdf';
  String? fileUrl;
  String? errorMessage;
  Uint8List? editedBytes;
  bool isLoading = true;
  bool isSaving = false;
  bool isPdfLoaded = false;
  bool isHighlighting = false;
  bool get canUndo => _undoActions.isNotEmpty;
  int pageCount = 0;
  int viewerRevision = 0;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments is Map) {
      documentId = (arguments['documentId'] ?? '').toString();
      documentName = (arguments['documentName'] ?? documentName).toString();
    } else if (arguments is String) {
      documentId = arguments;
    }
    if (documentId.isEmpty) {
      errorMessage = 'Select a document before opening the PDF editor.';
      isLoading = false;
      update();
      return;
    }
    loadDocument();
  }

  Future<void> loadDocument() async {
    isLoading = true;
    errorMessage = null;
    update();
    try {
      final detail = await _service.getDocument(documentId);
      final document = _map(detail.data);
      final payload = _map(document['document'] ?? document);
      documentName =
          (payload['name'] ?? payload['filename'] ?? documentName).toString();

      final response = await _service.getFileUrl(documentId);
      final data = _map(response.data);
      fileUrl = (data['url'] ?? _map(data['file'])['url'])?.toString();
      if (fileUrl == null || fileUrl!.isEmpty) {
        throw const FormatException('The document URL was not returned.');
      }
    } catch (error) {
      errorMessage = _message(error);
    } finally {
      isLoading = false;
      update();
    }
  }

  void toggleHighlight() {
    isHighlighting = !isHighlighting;
    viewerController.annotationMode = isHighlighting
        ? PdfAnnotationMode.highlight
        : PdfAnnotationMode.none;
    update();
  }

  void onAnnotationAdded(Annotation annotation) {
    editedBytes = null;
    _undoActions.add(const _UndoAction.isAnnotation());
    update();
  }

  void onDocumentLoaded(PdfDocumentLoadedDetails details) {
    isPdfLoaded = true;
    pageCount = details.document.pages.count;
    update();
  }

  void onDocumentLoadFailed(PdfDocumentLoadFailedDetails details) {
    errorMessage = details.description;
    isPdfLoaded = false;
    update();
  }

  Future<void> addText(String value) =>
      _addPageText(value, isSignature: false);

  Future<void> addSignature(String value) =>
      _addPageText(value, isSignature: true);

  Future<void> _addPageText(String value, {required bool isSignature}) async {
    final text = value.trim();
    if (text.isEmpty || !isPdfLoaded) return;
    try {
      final previousBytes = Uint8List.fromList(
        await viewerController.saveDocument(),
      );
      final pdf = PdfDocument(inputBytes: previousBytes);
      final pageIndex = viewerController.pageNumber - 1;
      final page = pdf.pages[pageIndex];
      final size = page.getClientSize();
      final font = PdfStandardFont(
        PdfFontFamily.helvetica,
        isSignature ? 20 : 14,
        style: isSignature ? PdfFontStyle.italic : PdfFontStyle.regular,
      );
      final left = isSignature ? size.width * .55 : 36.0;
      final top = isSignature ? size.height - 90 : 48.0;
      page.graphics.drawString(
        text,
        font,
        brush: PdfSolidBrush(PdfColor(20, 45, 60)),
        bounds: Rect.fromLTWH(left, top, size.width - left - 24, 36),
      );
      final updatedBytes = Uint8List.fromList(await pdf.save());
      pdf.dispose();
      _undoActions.add(_UndoAction(previousBytes));
      _showUpdatedPdf(updatedBytes);
    } catch (error) {
      _showError(_message(error));
    }
  }

  Future<void> undo() async {
    if (_undoActions.isEmpty) return;
    final action = _undoActions.removeLast();
    if (action.isAnnotation) {
      final annotations = viewerController.getAnnotations();
      if (annotations.isNotEmpty) {
        viewerController.removeAnnotation(annotations.last);
      }
      isHighlighting = false;
      viewerController.annotationMode = PdfAnnotationMode.none;
    } else if (action.previousBytes != null) {
      _showUpdatedPdf(action.previousBytes!);
    }
    update();
  }

  Future<void> sharePdf() async {
    if (!isPdfLoaded) return;
    try {
      final bytes = editedBytes ??
          Uint8List.fromList(await viewerController.saveDocument());
      await SharePlus.instance.share(
        ShareParams(
          title: documentName,
          files: [
            XFile.fromData(bytes, mimeType: 'application/pdf'),
          ],
          fileNameOverrides: [documentName],
        ),
      );
    } catch (error) {
      _showError(_message(error));
    }
  }

  Future<void> saveCopy() async {
    if (!isPdfLoaded || isSaving) return;
    isSaving = true;
    update();
    try {
      final bytes = editedBytes ??
          Uint8List.fromList(await viewerController.saveDocument());
      await _service.replaceFile(
        id: documentId,
        bytes: bytes,
        filename: _copyName(documentName),
        asCopy: true,
      );
      AppSnackbar.showSuccess(
        title: 'Edit PDF',
        message: 'Edited copy saved successfully.',
      );
      Get.back();
    } catch (error) {
      _showError(_message(error));
    } finally {
      isSaving = false;
      update();
    }
  }

  void _showUpdatedPdf(Uint8List bytes) {
    viewerController.dispose();
    viewerController = PdfViewerController();
    editedBytes = bytes;
    isPdfLoaded = false;
    isHighlighting = false;
    viewerRevision++;
    update();
  }

  String _copyName(String name) {
    final baseName = name.toLowerCase().endsWith('.pdf')
        ? name.substring(0, name.length - 4)
        : name;
    return '$baseName (edited).pdf';
  }

  Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : {};

  String _message(Object error) =>
      error is ApiException ? error.message : error.toString();

  void _showError(String message) {
    AppSnackbar.showError(title: 'Edit PDF', message: message);
  }

  @override
  void onClose() {
    viewerController.dispose();
    super.onClose();
  }
}

class _UndoAction {
  const _UndoAction(this.previousBytes) : isAnnotation = false;

  const _UndoAction.isAnnotation()
      : previousBytes = null,
        isAnnotation = true;

  final Uint8List? previousBytes;
  final bool isAnnotation;
}
