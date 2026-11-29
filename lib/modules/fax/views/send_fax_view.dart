import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

class SendFaxView extends StatelessWidget {
  const SendFaxView({super.key});

  @override
  Widget build(BuildContext context) {
    final steps = [
      (Icons.description_outlined, 'Select a Document', 'Choose an IRS form or PDF file', () => Get.toNamed(AppRoutes.selectFaxDocument)),
      (Icons.visibility_outlined, 'Preview Document', 'Review your document', () => Get.toNamed(AppRoutes.previewEdit, arguments: AppRoutes.addFaxDetails)),
      (Icons.person_outline, 'Enter Recipient Details', 'Add recipient name and fax number', () => Get.toNamed(AppRoutes.addFaxDetails)),
      (Icons.send_outlined, 'Send Fax', 'Track status and get confirmation', () => Get.toNamed(AppRoutes.faxHistory)),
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
                      const Text('Send a Fax', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Image.asset(AppAssets.faxSendHero, width: 170, height: 140, fit: BoxFit.contain),
                  const SizedBox(height: 18),
                  for (final step in steps) ...[
                    InkWell(
                      onTap: step.$4,
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(color: Color(0xFFEAF7FB), shape: BoxShape.circle),
                              child: Icon(step.$1, size: 19, color: AppColors.cyan),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(step.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
                                  const SizedBox(height: 2),
                                  Text(step.$3, style: const TextStyle(fontSize: 11.5, color: AppColors.grey)),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right, color: AppColors.grey, size: 20),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => Get.toNamed(AppRoutes.selectFaxDocument),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                      child: const Text('Start Sending Fax  →', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700)),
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
