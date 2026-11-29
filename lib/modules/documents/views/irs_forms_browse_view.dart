import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/documents_controller.dart';

class IrsFormsBrowseView extends StatelessWidget {
  const IrsFormsBrowseView({super.key});

  @override
  Widget build(BuildContext context) {
    const categories = ['Popular', 'Individual', 'Business', 'Payments'];
    const forms = [
      ('1040', 'Form 1040', 'U.S. Individual Income Tax Return', 'PDF · 2 pages', true),
      ('W-4', 'Form W-4', "Employee's Withholding Certificate", 'PDF · 4 pages', false),
      ('W-9', 'Form W-9', 'Request for Taxpayer ID Number', 'PDF · 6 pages', false),
      ('4868', 'Form 4868', 'Extension of Time to File', 'PDF · 4 pages', false),
      ('9465', 'Form 9465', 'Installment Agreement Request', 'PDF · 3 pages', false),
      ('1099-NEC', 'Form 1099-NEC', 'Nonemployee Compensation', 'PDF · 6 pages', false),
    ];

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
                          const Text('IRS Forms', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: 'Search by name or form number',
                          hintStyle: const TextStyle(fontSize: 13.5, color: AppColors.grey),
                          prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.grey),
                          filled: true,
                          fillColor: AppColors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (int i = 0; i < categories.length; i++) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: i == 0 ? AppColors.primary : AppColors.white,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  categories[i],
                                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: i == 0 ? AppColors.white : AppColors.ink),
                                ),
                              ),
                              if (i < categories.length - 1) const SizedBox(width: 8),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      for (final form in forms) ...[
                        InkWell(
                          onTap: () => Get.toNamed(AppRoutes.irsFormDetails, arguments: form.$2),
                          borderRadius: BorderRadius.circular(18),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                            child: Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(color: const Color(0xFFFEF0F0), borderRadius: BorderRadius.circular(12)),
                                  child: Center(
                                    child: Text(form.$1, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: AppColors.error)),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(form.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
                                      const SizedBox(height: 2),
                                      Text(form.$3, style: const TextStyle(fontSize: 11.5, color: AppColors.grey)),
                                      const SizedBox(height: 2),
                                      Text(form.$4, style: const TextStyle(fontSize: 11, color: AppColors.lightGrey)),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: form.$5 ? const Color(0xFF28B463) : const Color(0xFFE6F6FA),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    form.$5 ? Icons.check : Icons.download_outlined,
                                    size: 17,
                                    color: form.$5 ? AppColors.white : AppColors.cyan,
                                  ),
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
