import 'dart:async';
import 'dart:typed_data';

import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../widgets/pdf_editor_text_input_dialog.dart';
import 'pdf_editor_actions_mixin.dart';
import 'pdf_editor_error_helpers.dart';
import 'pdf_editor_pdf_operations.dart';

mixin PdfEditorTextActionsMixin on GetxController, PdfEditorActionsMixin {
  @override
  bool get isPdfLoaded;
  @override
  PdfViewerController get viewerController;
  @override
  bool get isTextEditingMode;
  @override
  set isTextEditingMode(bool value);

  void requestTextEditing() {
    if (!isPdfLoaded) {
      showPdfEditorError('Wait for the PDF to finish loading.');
      return;
    }
    isTextEditingMode = !isTextEditingMode;
    update();
    if (isTextEditingMode) {
      Get.snackbar(
        'Edit PDF',
        'Tap text or a blank area to edit. Tap Text again to cancel.',
      );
    } else if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }
  }

  void cancelTextEditing() {
    if (!isTextEditingMode) return;
    isTextEditingMode = false;
    update();
  }

  void onPdfTap(PdfGestureDetails details) {
    if (!isTextEditingMode || details.pageNumber < 1) return;
    isTextEditingMode = false;
    update();
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
    unawaited(_editAtPosition(details));
  }

  Future<void> _editAtPosition(PdfGestureDetails details) async {
    try {
      final bytes = Uint8List.fromList(await viewerController.saveDocument());
      final target = PdfEditorPdfOperations.findTextTargetAt(
        inputBytes: bytes,
        pageIndex: details.pageNumber - 1,
        position: details.pagePosition,
      );
      final value = await Get.dialog<String>(
        PdfEditorTextInputDialog(
          title: target.text.isEmpty ? 'Add PDF text' : 'Edit PDF text',
          hint: 'Enter text',
          initialText: target.text,
          cursorOffset: target.cursorOffset,
        ),
      );
      if (value == null || (target.text.isEmpty && value.trim().isEmpty)) {
        return;
      }
      await replaceTextAt(
        pageIndex: details.pageNumber - 1,
        bounds: target.bounds,
        text: value,
      );
    } catch (error) {
      showPdfEditorError(pdfEditorMessage(error));
    }
  }
}
