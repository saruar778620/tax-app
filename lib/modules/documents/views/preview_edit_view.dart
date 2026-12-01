import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';

class PreviewEditView extends StatelessWidget {
  const PreviewEditView({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments;
    final documentArguments = arguments is Map
        ? Map<String, dynamic>.from(arguments)
        : <String, dynamic>{};
    final editorArguments = {
      'documentId': documentArguments['documentId'] ?? '',
      'documentName': documentArguments['documentName'] ?? 'Document.pdf',
    };
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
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
                      const Expanded(
                        child: Text('Preview & Edit', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                      ),
                      IconButton(
                        onPressed: () => Get.toNamed(
                          AppRoutes.pdfEditor,
                          arguments: editorArguments,
                        ),
                        icon: const Icon(Icons.edit_outlined, size: 20, color: AppColors.ink),
                      ),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.refresh, size: 20, color: AppColors.ink)),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: const [BoxShadow(color: Color(0x140A2540), blurRadius: 16, offset: Offset(0, 6))],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('1040', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink)),
                              Text('2024', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
                            ],
                          ),
                          const Text('U.S. Individual Income Tax Return', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
                          const Divider(height: 18, color: AppColors.border),
                          _formLine('YOUR FIRST NAME', 'JOHN D.'),
                          _formLine('HOME ADDRESS', '742 EVERGREEN TERRACE, APT 4B'),
                          const Divider(height: 18, color: AppColors.border),
                          _amountLine('1a  Wages, tips (W-2, box 1)', '\$64,850.00'),
                          _amountLine('2b  Taxable interest', '\$142.30'),
                          _amountLine('9   Total income', '\$64,992.30', highlight: AppColors.cyan),
                          _amountLine('12  Standard deduction', '\$14,600.00'),
                          _amountLine('15  Taxable income', '\$50,392.30'),
                          _amountLine('34  Refund overpaid', '\$1,240.00', highlight: const Color(0xFF2E9E6B)),
                          const SizedBox(height: 24),
                          const Align(
                            alignment: Alignment.centerRight,
                            child: Text('John Doe', style: TextStyle(fontFamily: 'Georgia', fontStyle: FontStyle.italic, fontSize: 14, color: AppColors.cyan)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(999)),
                  child: const Text('1 / 8', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: AppColors.white)),
                ),
                const SizedBox(height: 12),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _toolItem(Icons.text_fields, 'Text', () => Get.toNamed(AppRoutes.pdfEditor, arguments: editorArguments)),
                      _toolItem(Icons.highlight, 'Highlight', () => Get.toNamed(AppRoutes.pdfEditor, arguments: editorArguments)),
                      _toolItem(Icons.edit_outlined, 'Sign', () => Get.toNamed(AppRoutes.pdfEditor, arguments: editorArguments)),
                      _toolItem(Icons.more_horiz, 'More', () {}),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        final nextRoute = documentArguments['nextRoute'];
                        if (nextRoute is String) {
                          Get.toNamed(nextRoute);
                          return;
                        }
                        AppSnackbar.showSuccess(title: 'Saved', message: 'Changes saved to document.');
                        Get.back();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                      ),
                      child: Text(
                        documentArguments['nextRoute'] is String
                            ? 'Continue  →'
                            : 'Save Changes  →',
                        style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _formLine(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 8.5, color: AppColors.grey)),
            Text(value, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
          ],
        ),
      );

  Widget _amountLine(String label, String amount, {Color highlight = AppColors.ink}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 10.5, color: AppColors.grey)),
            Text(amount, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: highlight)),
          ],
        ),
      );

  Widget _toolItem(IconData icon, String label, VoidCallback onTap) => InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: const Color(0xFFF3F6F9), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, size: 18, color: AppColors.ink),
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 11, color: AppColors.grey)),
          ],
        ),
      );
}
