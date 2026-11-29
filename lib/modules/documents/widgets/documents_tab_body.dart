import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/documents_controller.dart';
import '../models/document_item_model.dart';
import 'documents_empty_state.dart';
import 'send_fax_banner_card.dart';

class DocumentsTabBody extends StatelessWidget {
  const DocumentsTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DocumentsController>(
      builder: (controller) {
        final items = controller.filteredDocuments;
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Documents',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 16),
                SendFaxBannerCard(onSendFax: controller.sendFax),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Recent Uploads',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.documentCategories),
                      child: const Text(
                        'See All',
                        style: TextStyle(fontSize: 12.5, color: AppColors.grey),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _tabChip('My Documents', controller.selectedTabIndex == 0,
                        () => controller.selectTab(0)),
                    const SizedBox(width: 10),
                    _tabChip('IRS Forms', controller.selectedTabIndex == 1,
                        () => controller.selectTab(1)),
                  ],
                ),
                const SizedBox(height: 16),
                if (items.isEmpty)
                  DocumentsEmptyState(onUpload: controller.openUploadSheet)
                else
                  for (final doc in items) ...[
                    _documentCard(doc, () => controller.openDeleteSheet(doc)),
                    const SizedBox(height: 10),
                  ],
                if (controller.selectedTabIndex == 1) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Get.toNamed(AppRoutes.irsFormsBrowse),
                      child: const Text('Browse All IRS Forms'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _tabChip(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: active ? AppColors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }

  Widget _documentCard(DocumentItemModel doc, VoidCallback onMenuTap) {
    return InkWell(
      onTap: () => Get.toNamed(AppRoutes.previewEdit),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0A2540),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(AppAssets.pdfIcon, width: 34, height: 34, fit: BoxFit.contain),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doc.title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  doc.timestamp,
                  style: const TextStyle(fontSize: 11.5, color: AppColors.grey),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onMenuTap,
            icon: const Icon(Icons.more_horiz, color: AppColors.grey),
          ),
        ],
      ),
      ),
    );
  }
}
