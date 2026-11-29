import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/tax_services_controller.dart';
import '../models/tax_services_models.dart';
import '../widgets/tax_services_widgets.dart';

class IrsOfficeDetailsView extends StatelessWidget {
  const IrsOfficeDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaxServicesController>();
    final office = Get.arguments is IrsOfficeModel
        ? Get.arguments as IrsOfficeModel
        : controller.nearbyOffices.first;
    const services = [
      'Tax return assistance',
      'Payment help',
      'Account services',
      'And more...',
    ];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 270,
                  width: double.infinity,
                  child: Image.asset(AppAssets.irsOfficeHero, fit: BoxFit.cover),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.2),
                          Colors.black.withValues(alpha: 0.65),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 44,
                  left: 16,
                  child: InkWell(
                    onTap: () => Get.back(),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.35),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.chevron_left, color: AppColors.white),
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 24,
                  child: Text(
                    office.name,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.white),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(office.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink)),
                  const SizedBox(height: 16),
                  _detailRow(Icons.location_on_outlined, office.address),
                  const SizedBox(height: 12),
                  _detailRow(Icons.phone_outlined, office.phone),
                  const SizedBox(height: 12),
                  _detailRow(Icons.access_time, office.hours),
                  const SizedBox(height: 22),
                  const Text('Available Services', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink)),
                  const SizedBox(height: 12),
                  for (final s in services) ...[
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(color: Color(0xFFE6F6FA), shape: BoxShape.circle),
                          child: const Icon(Icons.check, size: 13, color: AppColors.cyan),
                        ),
                        const SizedBox(width: 10),
                        Text(s, style: const TextStyle(fontSize: 13.5, color: AppColors.grey)),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 14),
                  TaxServiceActionButtons(
                    primaryLabel: 'Contact IRS',
                    primaryIcon: Icons.phone_outlined,
                    onPrimaryTap: () => controller.triggerAction('Calling IRS', 'Dialing ${office.phone}...'),
                    secondaryLabel: 'Visit Official Website',
                    secondaryIcon: Icons.language,
                    showExternalIcon: true,
                    onSecondaryTap: () => controller.triggerAction('IRS Website', 'Opening www.irs.gov...'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.cyan),
        const SizedBox(width: 12),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 13.5, color: AppColors.ink))),
      ],
    );
  }
}
