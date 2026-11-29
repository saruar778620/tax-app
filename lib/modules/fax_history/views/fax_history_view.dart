import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/fax_history_controller.dart';
import '../widgets/fax_filter_chips.dart';
import '../widgets/fax_history_card.dart';
import '../widgets/fax_history_header.dart';

class FaxHistoryView extends StatelessWidget {
  const FaxHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FaxHistoryController>(
      init: Get.isRegistered<FaxHistoryController>()
          ? Get.find<FaxHistoryController>()
          : FaxHistoryController(),
      builder: (controller) => Scaffold(
        body: Stack(
          children: [
            Image.asset(
              AppAssets.legalPageBg,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FaxHistoryHeader(),
                    const SizedBox(height: 16),
                    FaxFilterChips(
                      selectedFilter: controller.selectedFilter,
                      totalCount: controller.totalCount,
                      deliveredCount: controller.deliveredCount,
                      sendingCount: controller.sendingCount,
                      failedCount: controller.failedCount,
                      onFilterSelected: controller.setFilter,
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: controller.filteredItems.isEmpty
                          ? const Center(
                              child: Text(
                                'No fax records found',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            )
                          : ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              padding: const EdgeInsets.only(bottom: 24),
                              itemCount: controller.filteredItems.length,
                              itemBuilder: (context, index) {
                                final item = controller.filteredItems[index];
                                return FaxHistoryCard(
                                  item: item,
                                  onTap: () {
                                    Get.snackbar(
                                      item.fileName,
                                      '${item.statusLabel} to ${item.recipient}',
                                      snackPosition: SnackPosition.BOTTOM,
                                      margin: const EdgeInsets.all(16),
                                      backgroundColor: AppColors.ink,
                                      colorText: AppColors.white,
                                      duration: const Duration(seconds: 2),
                                    );
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
