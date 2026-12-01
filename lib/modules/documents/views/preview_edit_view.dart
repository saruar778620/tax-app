import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/pdf_editor_controller.dart';
import '../widgets/pdf_editor_document_viewer.dart';
import '../widgets/pdf_editor_signature_pad_dialog.dart';
import '../widgets/preview_edit_more_actions_sheet.dart';
import '../widgets/preview_edit_toolbar.dart';

class PreviewEditView extends StatelessWidget {
  const PreviewEditView({super.key});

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
                  _header(controller),
                  Expanded(
                    child: PdfEditorDocumentViewer(controller: controller),
                  ),
                  _pageCounter(controller),
                  const SizedBox(height: 12),
                  PreviewEditToolbar(
                    isEnabled: controller.isPdfLoaded && !controller.isSaving,
                    isTextEditing: controller.isTextEditingMode,
                    isHighlighting: controller.isHighlighting,
                    onText: controller.requestTextEditing,
                    onHighlight: controller.toggleHighlight,
                    onSign: () => _requestSignature(context, controller),
                    onMore: () => _openMoreActions(controller),
                  ),
                  _saveButton(controller),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(PdfEditorController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: Get.back,
            style: IconButton.styleFrom(
              backgroundColor: AppColors.white,
              fixedSize: const Size(38, 38),
              shape: const CircleBorder(),
            ),
            icon: const Icon(Icons.arrow_back, size: 18, color: AppColors.ink),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              controller.documentName == 'Document.pdf'
                  ? 'Preview & Edit'
                  : controller.documentName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Edit text',
            onPressed: controller.requestTextEditing,
            icon: Icon(
              Icons.edit_outlined,
              color: controller.isTextEditingMode
                  ? AppColors.cyan
                  : AppColors.ink,
            ),
          ),
          IconButton(
            tooltip: 'Restore original',
            onPressed: controller.restoreOriginal,
            icon: const Icon(Icons.refresh, color: AppColors.ink),
          ),
        ],
      ),
    );
  }

  Widget _pageCounter(PdfEditorController controller) {
    if (controller.pageCount == 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '${controller.currentPage} / ${controller.pageCount}',
        style: const TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
      ),
    );
  }

  Widget _saveButton(PdfEditorController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: controller.isPdfLoaded && !controller.isSaving
              ? () => _saveChanges(controller)
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          child: controller.isSaving
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(
                  controller.nextRoute == null
                      ? 'Save Changes  →'
                      : 'Continue  →',
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
        ),
      ),
    );
  }

  Future<void> _saveChanges(PdfEditorController controller) async {
    if (!await controller.saveChanges()) return;
    final nextRoute = controller.nextRoute;
    if (nextRoute == null || nextRoute.isEmpty) {
      Get.back();
    } else {
      Get.toNamed(nextRoute);
    }
  }

  Future<void> _requestSignature(
    BuildContext context,
    PdfEditorController controller,
  ) async {
    controller.cancelTextEditing();
    final strokes = await showDialog<List<List<Offset>>>(
      context: context,
      builder: (_) => const PdfEditorSignaturePadDialog(),
    );
    if (strokes != null) await controller.addSignature(strokes);
  }

  void _openMoreActions(PdfEditorController controller) {
    Get.bottomSheet(
      PreviewEditMoreActionsSheet(
        onUndo: controller.undo,
        canUndo: controller.canUndo,
        onShare: controller.sharePdf,
        onSaveCopy: controller.saveCopy,
        onRestore: controller.restoreOriginal,
      ),
      isScrollControlled: true,
    );
  }
}
