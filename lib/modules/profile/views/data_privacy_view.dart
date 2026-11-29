import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/profile_controller.dart';

class DataPrivacyView extends StatelessWidget {
  const DataPrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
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
                      _buildHeader(),
                      const SizedBox(height: 18),
                      _sectionLabel('PRIVACY CONTROLS'),
                      const SizedBox(height: 8),
                      _buildControlsCard(controller),
                      const SizedBox(height: 18),
                      _sectionLabel('YOUR DATA'),
                      const SizedBox(height: 8),
                      _buildDataActionsCard(controller),
                      const SizedBox(height: 12),
                      _buildDeleteAccountCard(controller),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () => Get.toNamed(AppRoutes.privacyPolicy),
                            child: const Text('Privacy Policy', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.cyan)),
                          ),
                          const SizedBox(width: 20),
                          GestureDetector(
                            onTap: () => Get.toNamed(AppRoutes.terms),
                            child: const Text('Terms & Conditions', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.cyan)),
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
      },
    );
  }

  Widget _buildHeader() {
    return Row(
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
        const Text('Data & Privacy', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
      ],
    );
  }

  Widget _sectionLabel(String text) => Text(
        text,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.7, color: AppColors.grey),
      );

  Widget _buildControlsCard(ProfileController controller) {
    final rows = [
      ('Save chat history', 'Keep your AI conversations so you can continue them later.', controller.saveChatHistory, controller.toggleSaveChatHistory),
      ('Usage analytics', 'Share anonymous usage data to help us improve the app.', controller.usageAnalytics, controller.toggleUsageAnalytics),
      ('Marketing emails', 'Tips, tax deadlines and product news.', controller.marketingEmails, controller.toggleMarketingEmails),
    ];
    return Container(
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(rows[i].$1, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
                        const SizedBox(height: 3),
                        Text(rows[i].$2, style: const TextStyle(fontSize: 11.5, color: AppColors.grey)),
                      ],
                    ),
                  ),
                  Switch(
                    value: rows[i].$3,
                    onChanged: rows[i].$4,
                    activeThumbColor: AppColors.white,
                    activeTrackColor: AppColors.cyan,
                  ),
                ],
              ),
            ),
            if (i < rows.length - 1) const Divider(height: 1, color: AppColors.border),
          ],
        ],
      ),
    );
  }

  Widget _buildDataActionsCard(ProfileController controller) {
    final actions = [
      (Icons.download_outlined, 'Download my data', () => controller.triggerDataAction('Download Data', 'Preparing your data export...')),
      (Icons.chat_bubble_outline, 'Delete all chats', () => controller.triggerDataAction('Delete Chats', 'All chats deleted.', isError: true)),
      (Icons.description_outlined, 'Delete all documents', () => controller.triggerDataAction('Delete Documents', 'All documents deleted.', isError: true)),
    ];
    return Container(
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        children: [
          for (int i = 0; i < actions.length; i++) ...[
            InkWell(
              onTap: actions[i].$3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    Icon(actions[i].$1, size: 19, color: AppColors.ink),
                    const SizedBox(width: 12),
                    Expanded(child: Text(actions[i].$2, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500, color: AppColors.ink))),
                    const Icon(Icons.chevron_right, size: 19, color: AppColors.grey),
                  ],
                ),
              ),
            ),
            if (i < actions.length - 1) const Divider(height: 1, indent: 46, color: AppColors.border),
          ],
        ],
      ),
    );
  }

  Widget _buildDeleteAccountCard(ProfileController controller) {
    return InkWell(
      onTap: controller.deleteAccount,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
        child: const Row(
          children: [
            Icon(Icons.delete_outline, size: 19, color: AppColors.error),
            SizedBox(width: 12),
            Expanded(child: Text('Delete Account', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.error))),
            Icon(Icons.chevron_right, size: 19, color: AppColors.grey),
          ],
        ),
      ),
    );
  }
}
