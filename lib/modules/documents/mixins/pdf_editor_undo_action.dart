import 'dart:typed_data';

class PdfEditorUndoAction {
  const PdfEditorUndoAction.snapshot(this.previousBytes) : isAnnotation = false;

  const PdfEditorUndoAction.annotation()
    : previousBytes = null,
      isAnnotation = true;

  final Uint8List? previousBytes;
  final bool isAnnotation;
}
