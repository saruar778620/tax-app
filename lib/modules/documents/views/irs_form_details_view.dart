import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';

class IrsFormDetailsView extends StatelessWidget {
  const IrsFormDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final formTitle = Get.arguments is String ? Get.arguments as String : 'Form 1040';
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
                crossAxisAlignment: CrossAxisAlignment.start,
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
                      Text(formTitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 48),
                    decoration: BoxDecoration(color: const Color(0xFFE7EFF4), borderRadius: BorderRadius.circular(20)),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [BoxShadow(color: Color(0x140A2540), blurRadius: 10, offset: Offset(0, 4))],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('1040', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink)),
                          const Text('U.S. Individual Income Tax Return 2026', style: TextStyle(fontSize: 8.5, color: AppColors.grey)),
                          const SizedBox(height: 10),
                          for (int i = 0; i < 8; i++) ...[
                            Container(
                              height: 4,
                              width: i % 3 == 2 ? 120 : double.infinity,
                              decoration: BoxDecoration(color: const Color(0xFFE6ECF1), borderRadius: BorderRadius.circular(2)),
                            ),
                            const SizedBox(height: 6),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('U.S. Individual Income Tax Return', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.ink)),
                  const SizedBox(height: 8),
                  const Text(
                    'Use Form 1040 to file your annual federal income tax return. Includes income, deductions, credits and refund or amount owed.',
                    style: TextStyle(fontSize: 12.5, height: 1.45, color: AppColors.grey),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      _statBox('Revision', '2026'),
                      const SizedBox(width: 10),
                      _statBox('Pages', '2'),
                      const SizedBox(width: 10),
                      _statBox('Size', '212 KB'),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: OutlinedButton.icon(
                            onPressed: () => Get.toNamed(AppRoutes.previewEdit),
                            icon: const Icon(Icons.visibility_outlined, size: 17),
                            label: const Text('Preview', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.white,
                              foregroundColor: AppColors.ink,
                              side: const BorderSide(color: AppColors.border),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton.icon(
                            onPressed: () => AppSnackbar.showSuccess(title: formTitle, message: '$formTitle downloaded.'),
                            icon: const Icon(Icons.download_outlined, size: 17),
                            label: const Text('Download PDF', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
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

  Widget _statBox(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 11, color: AppColors.grey)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.ink)),
          ],
        ),
      ),
    );
  }
}
