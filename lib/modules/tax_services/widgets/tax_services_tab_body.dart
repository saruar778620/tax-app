import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../routes/app_routes.dart';

class TaxServicesTabBody extends StatelessWidget {
  const TaxServicesTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppLogo(assetPath: AppAssets.splashLogo, width: 112),
            const SizedBox(height: 12),
            const Text(
              'Tax Services',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Access official tax services and\nresources.',
              style: TextStyle(fontSize: 13, height: 1.4, color: AppColors.grey),
            ),
            const SizedBox(height: 20),
            _serviceCard(
              leading: Image.asset(
                AppAssets.irsLogo,
                width: 50,
                height: 26,
                fit: BoxFit.contain,
                color: const Color(0xFF0A497B),
                filterQuality: FilterQuality.high,
              ),
              title: 'IRS Services',
              subtitle: 'Get federal tax information and\nservices.',
              onTap: () => Get.toNamed(AppRoutes.irsContact),
            ),
            const SizedBox(height: 12),
            _serviceCard(
              leading: Image.asset(
                AppAssets.irsLogo,
                width: 50,
                height: 26,
                fit: BoxFit.contain,
                color: const Color(0xFF0A497B),
                filterQuality: FilterQuality.high,
              ),
              title: 'IRS Payments',
              subtitle: 'Pay Your Tax Online',
              onTap: () => Get.toNamed(AppRoutes.irsPaymentPortal),
            ),
            const SizedBox(height: 12),
            _serviceCard(
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F6F9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.location_on, color: AppColors.primary, size: 22),
              ),
              title: 'State Tax Agencies',
              subtitle: "Find your state's tax agency and\ncontact details.",
              onTap: () => Get.toNamed(AppRoutes.stateTaxAgencySelect),
            ),
            const SizedBox(height: 12),
            _serviceCard(
              leading: Image.asset(AppAssets.idmeLogo, width: 48, height: 24, fit: BoxFit.contain),
              title: 'ID.me Account',
              subtitle: 'Create or access your ID.me account.',
              onTap: () => Get.toNamed(AppRoutes.idmeAccount),
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceCard({
    required Widget leading,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A0A2540),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(width: 52, child: Center(child: leading)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.35,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.grey, size: 20),
          ],
        ),
      ),
    );
  }
}
