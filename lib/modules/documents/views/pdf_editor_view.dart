import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/pdf_editor_controller.dart';
import '../widgets/pdf_editor_document_viewer.dart';
import '../widgets/pdf_editor_signature_pad_dialog.dart';
import '../widgets/pdf_editor_toolbar.dart';

class PdfEditorView extends StatelessWidget {
  const PdfEditorView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PdfEditorController>(
      builder: (controller) => Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
            ),
            SafeArea(
              child: Column(
                children: [
                  _buildHeader(controller),
                  Expanded(
                    child: PdfEditorDocumentViewer(controller: controller),
                  ),
                  PdfEditorToolbar(
                    isEnabled: controller.isPdfLoaded && !controller.isSaving,
                    isHighlighting: controller.isHighlighting,
                    isTextEditing: controller.isTextEditingMode,
                    canUndo: controller.canUndo,
                    onText: controller.requestTextEditing,
                    onHighlight: controller.toggleHighlight,
                    onSign: () {
                      controller.cancelTextEditing();
                      _requestSignature(context, controller);
                    },
                    onUndo: controller.undo,
                    onShare: controller.sharePdf,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(PdfEditorController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: Get.back,
            icon: const Icon(Icons.arrow_back, color: AppColors.ink),
          ),
          Expanded(
            child: Text(
              controller.documentName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
          TextButton(
            onPressed: controller.isPdfLoaded && !controller.isSaving
                ? controller.saveCopy
                : null,
            child: controller.isSaving
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save copy'),
          ),
        ],
      ),
    );
  }

  Future<void> _requestSignature(
    BuildContext context,
    PdfEditorController controller,
  ) async {
    final strokes = await showDialog<List<List<Offset>>>(
      context: context,
      builder: (_) => const PdfEditorSignaturePadDialog(),
    );
    if (strokes != null) await controller.addSignature(strokes);
  }
}
