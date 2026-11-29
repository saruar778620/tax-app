import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

class DocumentCategoriesView extends StatelessWidget {
  const DocumentCategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    const categories = [
      ('Income Documents', 'Salary slips, income statements', '08'),
      ('Tax Returns', 'Previous tax returns and filings', '08'),
      ('Receipts', 'Payments and purchase receipts', '08'),
      ('Business Expenses', 'Invoices and business costs', '08'),
      ('Other Documents', 'Other tax-related files', '08'),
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
                      const Text('Documents', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _chip('My Documents', true, () {}),
                      const SizedBox(width: 10),
                      _chip('IRS Forms', false, () => Get.toNamed(AppRoutes.irsFormsBrowse)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: 'Search your documents...',
                      hintStyle: const TextStyle(fontSize: 13.5, color: AppColors.grey),
                      filled: true,
                      fillColor: AppColors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(999), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (final cat in categories) ...[
                    InkWell(
                      onTap: () => Get.toNamed(AppRoutes.categoryPdfs, arguments: cat.$1),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                        child: Row(
                          children: [
                            Image.asset(AppAssets.folder3dIcon, width: 38, height: 38, fit: BoxFit.contain),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(cat.$1, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
                                  const SizedBox(height: 2),
                                  Text(cat.$2, style: const TextStyle(fontSize: 11.5, color: AppColors.grey)),
                                ],
                              ),
                            ),
                            Text(cat.$3, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.cyan)),
                            const SizedBox(width: 6),
                            const Icon(Icons.chevron_right, size: 18, color: AppColors.cyan),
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
  }

  Widget _chip(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: active ? AppColors.white : AppColors.ink),
        ),
      ),
    );
  }
}
