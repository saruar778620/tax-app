import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/tax_services_controller.dart';
import '../widgets/tax_services_widgets.dart';

class IrsContactView extends StatelessWidget {
  const IrsContactView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaxServicesController>();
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
                  const TaxServiceHeader(title: 'IRS Contact'),
                  const SizedBox(height: 28),
                  Center(
                    child: Column(
                      children: [
                        Image.asset(
                          AppAssets.irsLogo,
                          width: 120,
                          height: 46,
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.high,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Internal Revenue Service',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.ink),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Get help with your federal tax questions.',
                          style: TextStyle(fontSize: 12.5, color: AppColors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  TaxServiceActionButtons(
                    primaryLabel: 'Contact IRS',
                    primaryIcon: Icons.phone_outlined,
                    onPrimaryTap: () => Get.toNamed(AppRoutes.irsHelplines),
                    secondaryLabel: 'Visit Official Website',
                    secondaryIcon: Icons.language,
                    showExternalIcon: true,
                    onSecondaryTap: () => controller.triggerAction(
                      'IRS Website',
                      'Opening www.irs.gov...',
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Contact Information',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink),
                  ),
                  const SizedBox(height: 14),
                  _infoRow(
                    Icons.phone_outlined,
                    '1-800-829-1040',
                    subtitle: 'Mon – Fri, 7 AM – 7 PM (Local Time)',
                  ),
                  const SizedBox(height: 14),
                  _infoRow(Icons.language, 'www.irs.gov'),
                  const SizedBox(height: 18),
                  InkWell(
                    onTap: () => Get.toNamed(AppRoutes.findIrsOffices),
                    child: const Row(
                      children: [
                        Icon(Icons.location_on_outlined, size: 18, color: AppColors.cyan),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Find Nearby IRS Offices',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.cyan),
                          ),
                        ),
                        Icon(Icons.chevron_right, size: 18, color: AppColors.cyan),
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
  }

  Widget _infoRow(IconData icon, String title, {String? subtitle}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.cyan),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink)),
            if (subtitle != null) ...[
              const SizedBox(height: 2),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.grey)),
            ],
          ],
        ),
      ],
    );
  }
}
