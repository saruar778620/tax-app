import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';

class PdfEditorView extends StatelessWidget {
  const PdfEditorView({super.key});

  @override
  Widget build(BuildContext context) {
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
                      const Expanded(
                        child: Text('Edit PDF', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          AppSnackbar.showSuccess(title: 'Edit PDF', message: 'Copy saved successfully.');
                          Get.back();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                        ),
                        child: const Text('Save copy', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: const [BoxShadow(color: Color(0x140A2540), blurRadius: 16, offset: Offset(0, 6))],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Form 4868', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.ink)),
                          const SizedBox(height: 4),
                          const Text('Application for Automatic Extension of Time To File', style: TextStyle(fontSize: 10.5, color: AppColors.grey)),
                          const SizedBox(height: 18),
                          _placeholderLine(),
                          _placeholderLine(),
                          Container(
                            height: 12,
                            width: 210,
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(color: const Color(0xFFFFE57F), borderRadius: BorderRadius.circular(4)),
                          ),
                          _placeholderLine(),
                          _placeholderLine(),
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 12),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAF7FB),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: AppColors.cyan, width: 1.5),
                            ),
                            child: const Text('Keira Nkosi • Tax year 2026', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink)),
                          ),
                          for (int i = 0; i < 6; i++) _placeholderLine(),
                          const SizedBox(height: 16),
                          const Align(
                            alignment: Alignment.centerRight,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Keira N.', style: TextStyle(fontFamily: 'Georgia', fontStyle: FontStyle.italic, fontSize: 18, color: AppColors.cyan)),
                                Text('Signature', style: TextStyle(fontSize: 10, color: AppColors.grey)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 12, 20, 18),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _toolItem(Icons.text_fields, 'Text', true),
                      _toolItem(Icons.highlight, 'Highlight', false),
                      _toolItem(Icons.edit_outlined, 'Sign', false),
                      _toolItem(Icons.refresh, 'Undo', false),
                      _toolItem(Icons.share_outlined, 'Share', false),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholderLine() => Container(
        height: 6,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(color: const Color(0xFFE9EEF2), borderRadius: BorderRadius.circular(3)),
      );

  Widget _toolItem(IconData icon, String label, bool active) => Column(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: active ? AppColors.cyan : const Color(0xFFF3F6F9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: active ? AppColors.white : AppColors.ink),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 11, fontWeight: active ? FontWeight.w700 : FontWeight.w500, color: active ? AppColors.cyan : AppColors.grey)),
        ],
      );
}
