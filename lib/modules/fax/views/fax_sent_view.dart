import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/fax_controller.dart';

class FaxSentView extends StatelessWidget {
  const FaxSentView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FaxController>();
    final rows = [
      ('RECIPIENT', controller.recipientName),
      ('FAX NUMBER', controller.faxNumber),
      ('DOCUMENT', 'Tax_Return_2024.pdf'),
      ('SENT ON', 'Apr 15, 2026 · 10:24 AM'),
    ];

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
                      const Text('Fax Sent', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Image.asset(AppAssets.uploadSuccess3d, width: 88, height: 88, fit: BoxFit.contain),
                  const SizedBox(height: 18),
                  const Text('Fax Sent Successfully!', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: AppColors.ink)),
                  const SizedBox(height: 8),
                  const Text('Your fax has been sent to', style: TextStyle(fontSize: 12.5, color: AppColors.grey)),
                  const SizedBox(height: 2),
                  Text(controller.faxNumber, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (int i = 0; i < rows.length; i++) ...[
                          Text(rows[i].$1, style: const TextStyle(fontSize: 10.5, letterSpacing: 0.7, color: AppColors.grey)),
                          const SizedBox(height: 3),
                          Text(rows[i].$2, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
                          if (i < rows.length - 1) const Divider(height: 20, color: AppColors.border),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () => Get.offNamed(AppRoutes.faxHistory),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.ink,
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                      child: const Text('View History', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () => Get.offNamed(AppRoutes.sendFax),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                      child: const Text('Send Another Fax', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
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
}
