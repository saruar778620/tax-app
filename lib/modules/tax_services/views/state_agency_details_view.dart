import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/tax_services_controller.dart';
import '../models/tax_services_models.dart';
import '../widgets/tax_services_widgets.dart';

class StateAgencyDetailsView extends StatelessWidget {
  const StateAgencyDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaxServicesController>();
    final agency = Get.arguments is StateAgencyModel
        ? Get.arguments as StateAgencyModel
        : controller.featuredStates.first;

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
                  TaxServiceHeader(title: agency.name),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF084E65), Color(0xFF2AACC3)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: const Color(0x28FFFFFF),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.apartment_rounded, color: AppColors.white, size: 26),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(agency.agencyName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.white)),
                              const SizedBox(height: 3),
                              Text(agency.subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFFD6F1F8))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(agency),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: ElevatedButton.icon(
                            onPressed: () => controller.triggerAction('Calling Agency', 'Dialing ${agency.phone}...'),
                            icon: const Icon(Icons.phone_outlined, size: 17),
                            label: const Text('Call Agency', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: AppColors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: SizedBox(
                          height: 50,
                          child: OutlinedButton.icon(
                            onPressed: () => controller.triggerAction('Website', 'Opening ${agency.website}...'),
                            icon: const Icon(Icons.language, size: 17),
                            label: const Text('Visit Website', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.white,
                              foregroundColor: AppColors.ink,
                              side: const BorderSide(color: AppColors.border),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.help_outline, size: 17, color: AppColors.cyan),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Opens the official state website in your browser. TaxRelief gpt. is not affiliated with state agencies.',
                            style: TextStyle(fontSize: 12, height: 1.45, color: AppColors.grey),
                          ),
                        ),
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

  Widget _buildInfoCard(StateAgencyModel agency) {
    final rows = [
      (Icons.phone_outlined, 'Phone', agency.phone),
      (Icons.language, 'Website', agency.website),
      (Icons.location_on_outlined, 'Address', agency.address),
      (Icons.access_time, 'Hours', agency.hours),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(color: const Color(0xFFE6F8FC), borderRadius: BorderRadius.circular(12)),
                    child: Icon(rows[i].$1, size: 17, color: AppColors.cyan),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(rows[i].$2, style: const TextStyle(fontSize: 11.5, color: AppColors.grey)),
                        const SizedBox(height: 2),
                        Text(rows[i].$3, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink)),
                      ],
                    ),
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
}
