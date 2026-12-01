import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/pdf_editor_controller.dart';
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
                  Expanded(child: _buildPdf(controller)),
                  PdfEditorToolbar(
                    isHighlighting: controller.isHighlighting,
                    canUndo: controller.canUndo,
                    onText: () => _requestText(context, controller),
                    onHighlight: controller.toggleHighlight,
                    onSign: () => _requestSignature(context, controller),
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
            onPressed: controller.isSaving ? null : controller.saveCopy,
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

  Widget _buildPdf(PdfEditorController controller) {
    if (controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(controller.errorMessage!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              TextButton(
                onPressed: controller.loadDocument,
                child: const Text('Try again'),
              ),
            ],
          ),
        ),
      );
    }
    final bytes = controller.editedBytes;
    final key = ValueKey(controller.viewerRevision);
    if (bytes != null) {
      return SfPdfViewer.memory(
        bytes,
        key: key,
        controller: controller.viewerController,
        onDocumentLoaded: controller.onDocumentLoaded,
        onDocumentLoadFailed: controller.onDocumentLoadFailed,
        onAnnotationAdded: controller.onAnnotationAdded,
      );
    }
    return SfPdfViewer.network(
      controller.fileUrl!,
      key: key,
      controller: controller.viewerController,
      onDocumentLoaded: controller.onDocumentLoaded,
      onDocumentLoadFailed: controller.onDocumentLoadFailed,
      onAnnotationAdded: controller.onAnnotationAdded,
    );
  }

  Future<void> _requestText(
    BuildContext context,
    PdfEditorController controller,
  ) async {
    final value = await _askForText(context, 'Add text', 'Text to add');
    if (value != null) await controller.addText(value);
  }

  Future<void> _requestSignature(
    BuildContext context,
    PdfEditorController controller,
  ) async {
    final value = await _askForText(
      context,
      'Add signature',
      'Type your name',
    );
    if (value != null) await controller.addSignature(value);
  }

  Future<String?> _askForText(
    BuildContext context,
    String title,
    String hint,
  ) async {
    final textController = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: textController,
          autofocus: true,
          decoration: InputDecoration(hintText: hint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () =>
                Navigator.pop(dialogContext, textController.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    textController.dispose();
    return result;
  }
}
