import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/fax_controller.dart';
import '../models/fax_models.dart';

class FaxHistoryView extends StatelessWidget {
  const FaxHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FaxController>(
      builder: (controller) {
        final items = controller.filteredHistory;
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                          const Text('Fax History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                        ],
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          for (int i = 0; i < controller.historyFilters.length; i++) ...[
                            GestureDetector(
                              onTap: () => controller.selectHistoryFilter(i),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: i == controller.historyFilterIndex ? AppColors.primary : AppColors.white,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  controller.historyFilters[i],
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: i == controller.historyFilterIndex ? AppColors.white : AppColors.ink,
                                  ),
                                ),
                              ),
                            ),
                            if (i < controller.historyFilters.length - 1) const SizedBox(width: 8),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (_, index) => _historyCard(items[index]),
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

  Widget _historyCard(FaxHistoryItem item) {
    final (bg, fg, label) = switch (item.status) {
      FaxStatus.failed => (const Color(0xFFFDECEC), AppColors.error, '• Failed'),
      FaxStatus.sending => (const Color(0xFFFEF6E6), const Color(0xFFD49A1A), '• Sending'),
      FaxStatus.delivered => (const Color(0xFFEAF8F0), const Color(0xFF2E9E6B), '• Delivered'),
    };
    return InkWell(
      onTap: () => Get.toNamed(
        item.status == FaxStatus.failed ? AppRoutes.faxFailed : AppRoutes.faxDetails,
        arguments: item,
      ),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
              child: Icon(Icons.print_outlined, size: 19, color: fg),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
                  const SizedBox(height: 2),
                  Text('To ${item.recipient}', style: const TextStyle(fontSize: 12, color: AppColors.grey)),
                  const SizedBox(height: 2),
                  Text(item.timeAgo, style: const TextStyle(fontSize: 11, color: AppColors.lightGrey)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
                  child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg)),
                ),
                if (item.status == FaxStatus.failed) ...[
                  const SizedBox(height: 6),
                  const Text('Retry', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.cyan)),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
