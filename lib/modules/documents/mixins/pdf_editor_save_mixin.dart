import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../services/documents_service.dart';
import 'pdf_editor_error_helpers.dart';

mixin PdfEditorSaveMixin on GetxController {
  DocumentsService get documentsService;
  String get documentId;
  String get documentName;
  PdfViewerController get viewerController;
  Uint8List? get editedBytes;
  set editedBytes(Uint8List? value);
  Uint8List? get originalBytes;
  set originalBytes(Uint8List? value);
  bool get isPdfLoaded;
  bool get isSaving;
  set isSaving(bool value);

  Future<bool> saveChanges() async {
    if (!isPdfLoaded || isSaving) return false;
    isSaving = true;
    update();
    try {
      final bytes = Uint8List.fromList(await viewerController.saveDocument());
      if (bytes.isEmpty) {
        throw const FormatException('The edited PDF is empty.');
      }
      final response = await documentsService.replaceFile(
        id: documentId,
        bytes: bytes,
        filename: _pdfFileName(documentName),
      );
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not save edited document.'
              : response.message,
        );
      }
      editedBytes = Uint8List.fromList(bytes);
      AppSnackbar.showSuccess(
        title: 'Preview & Edit',
        message: 'Changes saved to the document.',
      );
      return true;
    } catch (error) {
      showPdfEditorError(pdfEditorMessage(error));
      return false;
    } finally {
      isSaving = false;
      update();
    }
  }

  Future<void> saveCopy() async {
    if (!isPdfLoaded || isSaving) return;
    isSaving = true;
    update();
    try {
      final bytes = Uint8List.fromList(await viewerController.saveDocument());
      if (bytes.isEmpty) {
        throw const FormatException('The edited PDF is empty.');
      }
      final response = await documentsService.replaceFile(
        id: documentId,
        bytes: bytes,
        filename: _copyName(documentName),
        asCopy: true,
      );
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not save edited copy.'
              : response.message,
        );
      }
      editedBytes = bytes;
      AppSnackbar.showSuccess(
        title: 'Edit PDF',
        message: 'Edited copy saved successfully.',
      );
      Get.back();
    } catch (error) {
      showPdfEditorError(pdfEditorMessage(error));
    } finally {
      isSaving = false;
      update();
    }
  }

  String _copyName(String name) {
    final baseName = name.toLowerCase().endsWith('.pdf')
        ? name.substring(0, name.length - 4)
        : name;
    return '$baseName (edited).pdf';
  }

  String _pdfFileName(String name) =>
      name.toLowerCase().endsWith('.pdf') ? name : '$name.pdf';
}
