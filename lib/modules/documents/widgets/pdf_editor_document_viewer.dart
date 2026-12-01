import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../controllers/pdf_editor_controller.dart';

class PdfEditorDocumentViewer extends StatelessWidget {
  const PdfEditorDocumentViewer({super.key, required this.controller});

  final PdfEditorController controller;

  @override
  Widget build(BuildContext context) {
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
    if (bytes != null) {
      return SfPdfViewer.memory(
        bytes,
        key: controller.viewerKey,
        controller: controller.viewerController,
        onDocumentLoaded: controller.onDocumentLoaded,
        onDocumentLoadFailed: controller.onDocumentLoadFailed,
        onPageChanged: controller.onPageChanged,
        onAnnotationAdded: controller.onAnnotationAdded,
        onTap: controller.onPdfTap,
        canShowTextSelectionMenu: false,
      );
    }
    return const Center(child: Text('The PDF document is not available.'));
  }
}
