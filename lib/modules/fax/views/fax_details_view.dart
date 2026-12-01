import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../controllers/fax_controller.dart';
import '../models/fax_models.dart';

class FaxDetailsView extends StatelessWidget {
  const FaxDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FaxController>();
    final item = Get.arguments is FaxHistoryItem
        ? Get.arguments as FaxHistoryItem
        : controller.historyItems[2];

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
                      const Text('Fax Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF084E65), Color(0xFF1F9EBA)]),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(color: const Color(0x28FFFFFF), borderRadius: BorderRadius.circular(14)),
                          child: const Icon(Icons.check, color: AppColors.white, size: 24),
                        ),
                        const SizedBox(width: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Delivered', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.white)),
                            const SizedBox(height: 2),
                            Text('${item.title} · ${item.pages} pages', style: const TextStyle(fontSize: 12.5, color: Color(0xFFD6F1F8))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildStatusTimeline(),
                  const SizedBox(height: 16),
                  _buildInfoCard(item),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: OutlinedButton.icon(
                            onPressed: () => Get.toNamed(
                              AppRoutes.previewEdit,
                              arguments: {
                                'documentId': item.documentId,
                                'documentName': item.title,
                              },
                            ),
                            icon: const Icon(Icons.visibility_outlined, size: 17),
                            label: const Text('View Document', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.white,
                              foregroundColor: AppColors.ink,
                              side: const BorderSide(color: AppColors.border),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton.icon(
                            onPressed: () => AppSnackbar.showSuccess(title: 'Receipt', message: 'Sharing receipt ${item.confirmationId}...'),
                            icon: const Icon(Icons.share_outlined, size: 17),
                            label: const Text('Share Receipt', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusTimeline() {
    const steps = [
      ('Queued', 'Yesterday · 4:38 PM', true),
      ('Sending', 'Yesterday · 4:39 PM', true),
      ('Delivered', 'Yesterday · 4:40 PM · 6 of 6 pages', false),
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Status', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink)),
          const SizedBox(height: 14),
          for (final s in steps)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    const Icon(Icons.check_circle, size: 20, color: Color(0xFF28B463)),
                    if (s.$3) Container(width: 1.5, height: 26, color: const Color(0xFF28B463)),
                  ],
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.$1, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
                    Text(s.$2, style: const TextStyle(fontSize: 11.5, color: AppColors.grey)),
                    if (s.$3) const SizedBox(height: 12),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(FaxHistoryItem item) {
    final rows = [
      ('Recipient', item.recipient),
      ('Fax number', item.faxNumber),
      ('Confirmation ID', item.confirmationId),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(rows[i].$1, style: const TextStyle(fontSize: 12.5, color: AppColors.grey)),
                  Text(rows[i].$2, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.ink)),
                ],
              ),
            ),
            if (i < rows.length - 1) const Divider(height: 1, color: AppColors.border),
          ],
        ],
      ),
    );
  }
}
