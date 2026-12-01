import 'dart:typed_data';
import 'dart:ui' show Offset, Rect;

import 'package:flutter/widgets.dart' show GlobalKey, WidgetsBinding;
import 'package:get/get.dart';
import 'package:share_plus_platform_interface/share_plus_platform_interface.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import 'pdf_editor_error_helpers.dart';
import 'pdf_editor_pdf_operations.dart';
import 'pdf_editor_undo_action.dart';

mixin PdfEditorActionsMixin on GetxController {
  PdfViewerController get viewerController;
  set viewerController(PdfViewerController value);
  GlobalKey<SfPdfViewerState> get viewerKey;
  set viewerKey(GlobalKey<SfPdfViewerState> value);
  String get documentName;
  Uint8List? get editedBytes;
  set editedBytes(Uint8List? value);
  Uint8List? get originalBytes;
  set originalBytes(Uint8List? value);
  bool get isPdfLoaded;
  set isPdfLoaded(bool value);
  bool get isHighlighting;
  set isHighlighting(bool value);
  bool get isTextEditingMode;
  set isTextEditingMode(bool value);
  int get pageCount;
  set pageCount(int value);

  final List<PdfEditorUndoAction> _undoActions = [];
  bool get canUndo => _undoActions.isNotEmpty;

  void toggleHighlight() {
    if (!isPdfLoaded) {
      showPdfEditorError('Wait for the PDF to finish loading.');
      return;
    }
    final enable = !isHighlighting;
    try {
      viewerController.annotationMode = enable
          ? PdfAnnotationMode.highlight
          : PdfAnnotationMode.none;
      isHighlighting = enable;
      isTextEditingMode = false;
    } catch (error) {
      isHighlighting = false;
      showPdfEditorError(pdfEditorMessage(error));
    }
    update();
  }

  void onAnnotationAdded(Annotation _) {
    _undoActions.add(const PdfEditorUndoAction.annotation());
    update();
  }

  Future<void> replaceTextAt({
    required int pageIndex,
    required Rect bounds,
    required String text,
  }) async {
    if (!isPdfLoaded) {
      showPdfEditorError('Wait for the PDF to finish loading.');
      return;
    }
    try {
      final previousBytes = await _captureCurrentPdf();
      final updatedBytes = await PdfEditorPdfOperations.replaceText(
        inputBytes: previousBytes,
        pageIndex: pageIndex,
        bounds: bounds,
        text: text,
      );
      _undoActions.add(PdfEditorUndoAction.snapshot(previousBytes));
      _showUpdatedPdf(updatedBytes);
    } catch (error) {
      showPdfEditorError(pdfEditorMessage(error));
    }
  }

  Future<void> addSignature(List<List<Offset>> strokes) async {
    if (strokes.every((stroke) => stroke.isEmpty)) {
      showPdfEditorError('Draw your signature before adding it.');
      return;
    }
    if (!isPdfLoaded) {
      showPdfEditorError('Wait for the PDF to finish loading.');
      return;
    }
    final pageNumber = viewerController.pageNumber;
    if (pageNumber < 1 || pageNumber > pageCount) {
      showPdfEditorError('Wait for the PDF page to load.');
      return;
    }
    try {
      final previousBytes = await _captureCurrentPdf();
      final updatedBytes = await PdfEditorPdfOperations.addSignature(
        inputBytes: previousBytes,
        pageIndex: pageNumber - 1,
        strokes: strokes,
      );
      _undoActions.add(PdfEditorUndoAction.snapshot(previousBytes));
      _showUpdatedPdf(updatedBytes);
    } catch (error) {
      showPdfEditorError(pdfEditorMessage(error));
    }
  }

  Future<void> undo() async {
    isTextEditingMode = false;
    if (_undoActions.isEmpty || !isPdfLoaded) return;
    final action = _undoActions.last;
    if (action.isAnnotation) {
      final annotations = viewerController.getAnnotations();
      if (annotations.isEmpty) {
        showPdfEditorError('There is no annotation to undo.');
        return;
      }
      _undoActions.removeLast();
      viewerController.removeAnnotation(annotations.last);
      isHighlighting = false;
      viewerController.annotationMode = PdfAnnotationMode.none;
    } else {
      _undoActions.removeLast();
      _showUpdatedPdf(action.previousBytes!);
    }
    update();
  }

  void restoreOriginal() {
    final bytes = originalBytes;
    if (bytes == null || bytes.isEmpty) {
      showPdfEditorError('The original PDF is not available to restore.');
      return;
    }
    _undoActions.clear();
    _showUpdatedPdf(Uint8List.fromList(bytes));
  }

  Future<void> sharePdf() async {
    isTextEditingMode = false;
    if (!isPdfLoaded) {
      showPdfEditorError('Wait for the PDF to finish loading.');
      return;
    }
    try {
      final bytes = await _captureCurrentPdf();
      editedBytes = bytes;
      await SharePlatform.instance.share(
        ShareParams(
          title: documentName,
          files: [XFile.fromData(bytes, mimeType: 'application/pdf')],
          fileNameOverrides: [_pdfFileName(documentName)],
        ),
      );
    } catch (error) {
      showPdfEditorError(pdfEditorMessage(error));
    }
  }

  Future<Uint8List> _captureCurrentPdf() async {
    final bytes = Uint8List.fromList(await viewerController.saveDocument());
    if (bytes.isEmpty) throw const FormatException('The edited PDF is empty.');
    return bytes;
  }

  void _showUpdatedPdf(Uint8List bytes) {
    final previousController = viewerController;
    viewerController = PdfViewerController();
    viewerKey = GlobalKey<SfPdfViewerState>();
    isTextEditingMode = false;
    editedBytes = bytes;
    isPdfLoaded = false;
    isHighlighting = false;
    pageCount = 0;
    update();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      previousController.dispose();
    });
  }

  String _pdfFileName(String name) =>
      name.toLowerCase().endsWith('.pdf') ? name : '$name.pdf';
}
