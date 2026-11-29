import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/documents_controller.dart';
import '../widgets/send_fax_banner_card.dart';

class CategoryPdfsView extends StatelessWidget {
  const CategoryPdfsView({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryTitle = Get.arguments is String ? Get.arguments as String : 'Income Documents';
    return GetBuilder<DocumentsController>(
      builder: (controller) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () => Get.back(),
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                              child: const Icon(Icons.arrow_back, size: 18, color: AppColors.ink),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Text(categoryTitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SendFaxBannerCard(
                        title: 'Upload Your Documents',
                        subtitle: 'Securely store your important tax files.',
                        buttonLabel: 'Upload Document',
                        onSendFax: controller.openUploadSheet,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                        child: Row(
                          children: [
                            Image.asset(AppAssets.folder3dIcon, width: 38, height: 38),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(categoryTitle, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
                                  const SizedBox(height: 2),
                                  const Text('Salary slips, income statements', style: TextStyle(fontSize: 11.5, color: AppColors.grey)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: 'Search Category',
                          hintStyle: const TextStyle(fontSize: 13.5, color: AppColors.grey),
                          prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.grey),
                          filled: true,
                          fillColor: AppColors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
                        ),
                      ),
                      const SizedBox(height: 14),
                      for (final doc in controller.documents) ...[
                        InkWell(
                          onTap: () => Get.toNamed(AppRoutes.previewEdit),
                          borderRadius: BorderRadius.circular(18),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                            child: Row(
                              children: [
                                Image.asset(AppAssets.pdfIcon, width: 34, height: 34),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(doc.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
                                      const SizedBox(height: 3),
                                      Text(doc.timestamp, style: const TextStyle(fontSize: 11.5, color: AppColors.grey)),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => controller.openDeleteSheet(doc),
                                  icon: const Icon(Icons.more_horiz, color: AppColors.grey),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
