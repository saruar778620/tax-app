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
    return GetBuilder<TaxServicesController>(
      builder: (controller) {
        final info = controller.irsInfo;
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: SizedBox.expand(
            child: DecoratedBox(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppAssets.homepageBg),
                  fit: BoxFit.cover,
                ),
              ),
              child: SafeArea(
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
                            ),
                            const SizedBox(height: 12),
                            Text(
                              info?.name ?? 'Internal Revenue Service',
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: AppColors.ink,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Get help with your federal tax questions.',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppColors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (controller.isLoadingIrsInfo && info == null)
                        const Center(child: CircularProgressIndicator())
                      else if (controller.irsInfoError != null && info == null)
                        _errorState(
                          controller.irsInfoError!,
                          controller.fetchIrsInfo,
                        )
                      else ...[
                        TaxServiceActionButtons(
                          primaryLabel: 'IRS Help Lines',
                          primaryIcon: Icons.phone_outlined,
                          onPrimaryTap: () =>
                              Get.toNamed(AppRoutes.irsHelplines),
                          secondaryLabel: 'Visit Official Website',
                          secondaryIcon: Icons.language,
                          showExternalIcon: true,
                          onSecondaryTap: () => controller.openWebsite(
                            info?.website ?? 'www.irs.gov',
                            title: 'IRS Website',
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Contact Information',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 14),
                        _infoRow(Icons.phone_outlined, info?.phone ?? ''),
                        const SizedBox(height: 14),
                        _infoRow(Icons.language, info?.website ?? ''),
                        const SizedBox(height: 14),
                        _infoRow(Icons.access_time, info?.hours ?? ''),
                        const SizedBox(height: 18),
                        InkWell(
                          onTap: () => Get.toNamed(AppRoutes.findIrsOffices),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 18,
                                color: AppColors.cyan,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Find IRS Offices',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.cyan,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.chevron_right,
                                size: 18,
                                color: AppColors.cyan,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _infoRow(IconData icon, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.cyan),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
        ),
      ],
    );
  }

  Widget _errorState(String message, VoidCallback onRetry) {
    return Center(
      child: Column(
        children: [
          Text(message, textAlign: TextAlign.center),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
