import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/documents_controller.dart';
import '../models/document_category_model.dart';
import '../widgets/send_fax_banner_card.dart';

class CategoryPdfsView extends StatelessWidget {
  const CategoryPdfsView({super.key});

  @override
  Widget build(BuildContext context) {
    final category = Get.arguments is DocumentCategoryModel
        ? Get.arguments as DocumentCategoryModel
        : null;
    final title = category?.name ?? 'Documents';
    return GetBuilder<DocumentsController>(
      builder: (controller) => Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
            ),
            SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: Get.back,
                        icon: const Icon(Icons.arrow_back, color: AppColors.ink),
                      ),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SendFaxBannerCard(
                    title: 'Upload Your Documents',
                    subtitle: 'Securely store your important tax files.',
                    buttonLabel: 'Upload Document',
                    onSendFax: controller.openUploadSheet,
                  ),
                  const SizedBox(height: 12),
                  if (controller.isLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (controller.errorMessage != null)
                    Center(
                      child: Column(
                        children: [
                          Text(controller.errorMessage!),
                          TextButton(
                            onPressed: () => controller.fetchDocuments(
                              category: category?.key,
                            ),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    )
                  else if (controller.documents.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('No documents in this category yet.'),
                      ),
                    )
                  else
                    for (final doc in controller.documents) ...[
                      ListTile(
                        tileColor: AppColors.white,
                        leading: Image.asset(AppAssets.pdfIcon, width: 32),
                        title: Text(doc.title),
                        subtitle: Text(doc.timestamp),
                        onTap: () => controller.openDocument(doc),
                        trailing: IconButton(
                          onPressed: () => controller.openDocumentMenu(doc),
                          icon: const Icon(Icons.more_horiz),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
