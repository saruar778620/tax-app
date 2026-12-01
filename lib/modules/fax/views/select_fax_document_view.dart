import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../documents/controllers/documents_controller.dart';
import '../controllers/fax_controller.dart';

class SelectFaxDocumentView extends StatelessWidget {
  const SelectFaxDocumentView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FaxController>(
      builder: (controller) {
        final documents = Get.find<DocumentsController>().documents;
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
                      child: Row(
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
                          const Text('Select Documents', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          _chip('My Documents', controller.selectedDocTab == 0, () => controller.selectDocTab(0)),
                          const SizedBox(width: 10),
                          _chip('IRS Forms', controller.selectedDocTab == 1, () => controller.selectDocTab(1)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: TextField(
                              decoration: InputDecoration(
                                isDense: true,
                                hintText: 'Search your documents...',
                                hintStyle: const TextStyle(fontSize: 12, color: AppColors.grey),
                                prefixIcon: const Icon(Icons.search, size: 17, color: AppColors.grey),
                                filled: true,
                                fillColor: AppColors.white,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            flex: 2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999)),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Select Category', style: TextStyle(fontSize: 11, color: AppColors.grey)),
                                  Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.grey),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: documents.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (_, index) {
                          final document = documents[index];
                          final selected = controller.selectedDocumentId == document.id;
                          return InkWell(
                            onTap: () => controller.selectDocument(
                              document.id,
                              document.title,
                              index,
                            ),
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: selected ? AppColors.cyan : Colors.transparent, width: 1.5),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(AppAssets.pdfIcon, width: 32, height: 32),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(document.title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
                                        const SizedBox(height: 2),
                                        Text(document.timestamp, style: const TextStyle(fontSize: 11, color: AppColors.grey)),
                                      ],
                                    ),
                                  ),
                                  Icon(
                                    selected ? Icons.check_circle : Icons.radio_button_unchecked,
                                    color: selected ? AppColors.cyan : AppColors.border,
                                    size: 22,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: documents.isEmpty || controller.selectedDocumentId.isEmpty
                              ? null
                              : () => Get.toNamed(
                                    AppRoutes.previewEdit,
                                    arguments: {
                                      'documentId': controller.selectedDocumentId,
                                      'documentName': controller.selectedDocumentName,
                                      'nextRoute': AppRoutes.addFaxDetails,
                                    },
                                  ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                          ),
                          child: const Text('Continue  →', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _chip(String label, bool active, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(color: active ? AppColors.primary : AppColors.white, borderRadius: BorderRadius.circular(999)),
          child: Text(label, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: active ? AppColors.white : AppColors.ink)),
        ),
      );
}
