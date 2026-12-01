import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/fax_controller.dart';
import '../models/fax_models.dart';

class FaxFailedView extends StatelessWidget {
  const FaxFailedView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FaxController>();
    final item = Get.arguments is FaxHistoryItem
        ? Get.arguments as FaxHistoryItem
        : controller.activeFax;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 56, 20, 28),
              child: Column(
                children: [
                  Container(
                    width: 68,
                    height: 68,
                    decoration: const BoxDecoration(color: Color(0xFFFDECEC), shape: BoxShape.circle),
                    child: const Icon(Icons.cancel_outlined, size: 32, color: AppColors.error),
                  ),
                  const SizedBox(height: 18),
                  const Text('Fax failed to send', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: AppColors.ink)),
                  const SizedBox(height: 8),
                  const Text(
                    "The recipient's line was busy after 3 attempts.\nYour document wasn't delivered.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12.5, height: 1.45, color: AppColors.grey),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                    child: Column(
                      children: [
                        _row('Recipient', item?.recipient ?? controller.recipientName),
                        const Divider(height: 1, color: AppColors.border),
                        _row('Fax number', item?.faxNumber ?? controller.faxNumber),
                        const Divider(height: 1, color: AppColors.border),
                        _row('Document', '${item?.title ?? controller.selectedDocumentName} · ${item?.pages ?? 0} pages'),
                        const Divider(height: 1, color: AppColors.border),
                        _row('Attempted', 'Nov 23, 2026 · 9:14 AM'),
                        const Divider(height: 1, color: AppColors.border),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Status', style: TextStyle(fontSize: 12.5, color: AppColors.grey)),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(color: const Color(0xFFFDECEC), borderRadius: BorderRadius.circular(999)),
                                child: const Text('• Failed', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.error)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: item == null ? null : () => controller.retryFax(item),
                      icon: const Icon(Icons.refresh, size: 18),
                      label: const Text('Retry Fax', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () => Get.toNamed(AppRoutes.addFaxDetails),
                      icon: const Icon(Icons.edit_outlined, size: 17),
                      label: const Text('Edit Details', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.ink,
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 12.5, color: AppColors.grey)),
            Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink)),
          ],
        ),
      );
}
