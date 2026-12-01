import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../routes/app_routes.dart';
import '../../profile/widgets/profile_summary_card.dart';
import 'profile_logout_card.dart';

class ProfileTabBody extends StatelessWidget {
  const ProfileTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopBar(),
            const SizedBox(height: 16),
            const Text(
              'Profile',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.ink),
            ),
            const SizedBox(height: 14),
            _buildUserCard(),
            const SizedBox(height: 14),
            _buildUpgradeBanner(),
            const SizedBox(height: 14),
            _buildMenuCard(),
            const SizedBox(height: 12),
            const ProfileLogoutCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const AppLogo(assetPath: AppAssets.splashLogo, width: 112),
        InkWell(
          onTap: () => Get.toNamed(AppRoutes.notifications),
          borderRadius: BorderRadius.circular(999),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999)),
            child: const Row(
              children: [
                Icon(Icons.notifications_none_rounded, size: 17, color: AppColors.ink),
                SizedBox(width: 4),
                Text('3', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUserCard() => const ProfileSummaryCard();

  Widget _buildUpgradeBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1E24),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Image.asset(AppAssets.goldCrown, width: 28, height: 28),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Upgrade to Premium', style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700, color: AppColors.white)),
                SizedBox(height: 3),
                Text('Upgrade to Premium for a personalized experience.', style: TextStyle(fontSize: 11.5, color: AppColors.lightGrey)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.upgrade),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFF2E343D),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text('Upgrade >', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard() {
    final items = [
      (Icons.lock_outline, 'Change Password', () => Get.toNamed(AppRoutes.resetPassword)),
      (Icons.bookmark_border, 'Saved Articles', () => Get.toNamed(AppRoutes.savedArticles)),
      (Icons.print_outlined, 'Fax History', () => Get.toNamed(AppRoutes.faxHistory)),
      (Icons.workspace_premium_outlined, 'Subscription', () => Get.toNamed(AppRoutes.mySubscription)),
      (Icons.help_outline, 'Help & FAQs', () => Get.toNamed(AppRoutes.helpFaqs)),
      (Icons.support_agent_outlined, 'Contact Support', () => Get.toNamed(AppRoutes.contactSupport)),
      (Icons.smart_toy_outlined, 'AI Disclaimer', () => Get.toNamed(AppRoutes.aiChat)),
      (Icons.shield_outlined, 'Data & Privacy', () => Get.toNamed(AppRoutes.dataPrivacy)),
      (Icons.privacy_tip_outlined, 'Privacy Policy', () => Get.toNamed(AppRoutes.privacyPolicy)),
      (Icons.description_outlined, 'Terms & Conditions', () => Get.toNamed(AppRoutes.terms)),
    ];
    return Container(
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            InkWell(
              onTap: items[i].$3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                child: Row(
                  children: [
                    Icon(items[i].$1, size: 19, color: AppColors.ink),
                    const SizedBox(width: 12),
                    Expanded(child: Text(items[i].$2, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500, color: AppColors.ink))),
                    const Icon(Icons.chevron_right, size: 19, color: AppColors.grey),
                  ],
                ),
              ),
            ),
            if (i < items.length - 1) const Divider(height: 1, indent: 46, color: AppColors.border),
          ],
        ],
      ),
    );
  }

}
