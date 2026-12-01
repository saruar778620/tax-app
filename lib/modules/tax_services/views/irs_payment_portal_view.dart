import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/external_links.dart';
import '../controllers/tax_services_controller.dart';
import '../widgets/tax_services_widgets.dart';
import '../widgets/tax_service_interaction_widgets.dart';

class IrsPaymentPortalView extends StatelessWidget {
  const IrsPaymentPortalView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaxServicesController>();
    final info = controller.irsInfo;
    final services = [
      ('Pay Taxes', info?.paymentUrl ?? ExternalLinks.irsPayments),
      ('Payment Plan', info?.paymentPlanUrl ?? ExternalLinks.irsPaymentPlan),
      (
        'Check Payment Status',
        info?.paymentStatusUrl ?? ExternalLinks.irsPaymentStatus,
      ),
      (
        'View Payment Options',
        info?.paymentOptionsUrl ?? ExternalLinks.irsPaymentOptions,
      ),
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
                children: [
                  const TaxServiceHeader(title: 'IRS Payment Portal'),
                  const SizedBox(height: 28),
                  Image.asset(
                    AppAssets.irsLogo,
                    width: 120,
                    height: 46,
                    fit: BoxFit.contain,
                    filterQuality: FilterQuality.high,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Official IRS Payment Portal',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Make a tax payment, set up a payment plan,\nor check your payment status.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: AppColors.grey,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F7FB),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: const Color(0xFFDCECF7)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Popular Services:',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFE4EDF5)),
                          ),
                          child: Column(
                            children: [
                              for (int i = 0; i < services.length; i++) ...[
                                TaxServiceLinkRow(
                                  label: services[i].$1,
                                  onTap: () => controller.openWebsite(
                                    services[i].$2,
                                    title: 'IRS Payment Portal',
                                  ),
                                ),
                                if (i < services.length - 1)
                                  const Divider(
                                    height: 1,
                                    color: AppColors.border,
                                  ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () => controller.openWebsite(
                        info?.paymentUrl ?? ExternalLinks.irsPayments,
                        title: 'IRS Payment Portal',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Visit IRS Payment Portal',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.open_in_new, size: 16),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F7FB),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      "You'll be leaving TaxRelief GPT\nto access the official IRS website.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11.5,
                        height: 1.4,
                        color: AppColors.grey,
                      ),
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
}
