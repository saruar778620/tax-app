import 'dart:typed_data';

import 'package:flutter/widgets.dart' show GlobalKey, WidgetsBinding;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../core/constants/api_endpoints.dart';
import '../mixins/pdf_editor_actions_mixin.dart';
import '../mixins/pdf_editor_error_helpers.dart';
import '../mixins/pdf_editor_save_mixin.dart';
import '../mixins/pdf_editor_text_actions_mixin.dart';
import '../services/documents_service.dart';

class PdfEditorController extends GetxController
    with PdfEditorActionsMixin, PdfEditorSaveMixin, PdfEditorTextActionsMixin {
  PdfEditorController({this.initialArguments});

  final Map<String, dynamic>? initialArguments;
  final DocumentsService _service = Get.find<DocumentsService>();

  @override
  DocumentsService get documentsService => _service;
  @override
  PdfViewerController viewerController = PdfViewerController();
  @override
  GlobalKey<SfPdfViewerState> viewerKey = GlobalKey<SfPdfViewerState>();
  @override
  bool isTextEditingMode = false;

  @override
  String documentId = '';
  @override
  String documentName = 'Document.pdf';
  String? nextRoute;
  String? fileUrl;
  String? errorMessage;
  @override
  Uint8List? editedBytes;
  @override
  Uint8List? originalBytes;
  bool isLoading = true;
  @override
  bool isPdfLoaded = false;
  @override
  bool isHighlighting = false;
  @override
  bool isSaving = false;
  @override
  int pageCount = 0;
  int currentPage = 1;

  @override
  void onInit() {
    super.onInit();
    final arguments = initialArguments ?? Get.arguments;
    if (arguments is Map) {
      documentId =
          (arguments['documentId'] ??
                  arguments['document_id'] ??
                  arguments['id'] ??
                  arguments['_id'] ??
                  '')
              .toString();
      documentName =
          (arguments['documentName'] ??
                  arguments['document_name'] ??
                  arguments['name'] ??
                  arguments['filename'] ??
                  documentName)
              .toString();
      nextRoute = (arguments['nextRoute'] as String?)?.trim();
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
    isPdfLoaded = false;
    errorMessage = null;
    update();
    try {
      final response = await _service.getFileUrl(documentId);
      fileUrl = _extractUrl(response.data);
      if (fileUrl == null || fileUrl!.isEmpty) {
        throw const FormatException('The document URL was not returned.');
      }
      final bytes = await _service.downloadFile(fileUrl!);
      originalBytes = Uint8List.fromList(bytes);
      editedBytes = Uint8List.fromList(bytes);
    } catch (error) {
      errorMessage = pdfEditorMessage(error);
    } finally {
      isLoading = false;
      update();
    }
  }

  void onDocumentLoaded(PdfDocumentLoadedDetails details) {
    isPdfLoaded = true;
    pageCount = details.document.pages.count;
    currentPage = 1;
    update();
  }

  void onPageChanged(PdfPageChangedDetails details) {
    currentPage = details.newPageNumber;
    update();
  }

  void onDocumentLoadFailed(PdfDocumentLoadFailedDetails details) {
    errorMessage = details.description;
    isPdfLoaded = false;
    update();
  }

  String? _extractUrl(dynamic value) {
    if (value is String) return _normalizeUrl(value);
    if (value is! Map) return null;
    final map = Map<String, dynamic>.from(value);
    for (final key in [
      'url',
      'fileUrl',
      'file_url',
      'downloadUrl',
      'download_url',
      'pdfUrl',
      'pdf_url',
    ]) {
      final candidate = map[key];
      if (candidate is String && candidate.trim().isNotEmpty) {
        return _normalizeUrl(candidate);
      }
    }
    for (final key in ['file', 'document', 'data']) {
      final nested = _extractUrl(map[key]);
      if (nested != null) return nested;
    }
    return null;
  }

  String _normalizeUrl(String value) {
    final trimmed = value.trim();
    final uri = Uri.tryParse(trimmed);
    if (uri != null && uri.hasScheme) return trimmed;
    final base = Uri.parse(ApiEndpoints.baseUrl);
    if (trimmed.startsWith('/')) {
      return Uri(
        scheme: base.scheme,
        host: base.host,
        port: base.hasPort ? base.port : null,
        path: trimmed,
      ).toString();
    }
    return base.resolve(trimmed).toString();
  }

  @override
  void onClose() {
    final closingController = viewerController;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      closingController.dispose();
    });
    super.onClose();
  }
}
