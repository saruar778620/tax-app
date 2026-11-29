import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/fax_controller.dart';

class SendingFaxView extends StatelessWidget {
  const SendingFaxView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FaxController>(
      builder: (controller) {
        final pct = (controller.sendingProgress * 100).round();
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: Padding(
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
                          const Text('Sending Fax', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                        ],
                      ),
                      const SizedBox(height: 28),
                      Image.asset(AppAssets.faxSendingHero, width: 170, height: 135, fit: BoxFit.contain),
                      const SizedBox(height: 24),
                      const Text('Sending Your Fax...', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.ink)),
                      const SizedBox(height: 8),
                      const Text(
                        'Please wait while we securely send your\ndocument.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12.5, height: 1.45, color: AppColors.grey),
                      ),
                      const SizedBox(height: 20),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: controller.sendingProgress,
                          minHeight: 7,
                          backgroundColor: const Color(0xFFD9EEF5),
                          valueColor: const AlwaysStoppedAnimation(AppColors.cyan),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text('Sending... $pct%', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.ink)),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                        child: Column(
                          children: [
                            _row(Icons.description_outlined, 'Document', 'Form 1040.pdf'),
                            const SizedBox(height: 12),
                            _row(Icons.person_outline, 'Recipient', controller.recipientName),
                            const SizedBox(height: 12),
                            _row(Icons.print_outlined, 'Fax Number', controller.faxNumber),
                          ],
                        ),
                      ),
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

  Widget _row(IconData icon, String label, String value) => Row(
        children: [
          Icon(icon, size: 17, color: AppColors.cyan),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontSize: 12.5, color: AppColors.grey)),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.ink)),
        ],
      );
}
