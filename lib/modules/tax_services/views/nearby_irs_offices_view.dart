import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/tax_services_controller.dart';
import '../models/tax_services_models.dart';

class NearbyIrsOfficesView extends StatelessWidget {
  const NearbyIrsOfficesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaxServicesController>();
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.chevron_left, size: 26, color: AppColors.ink)),
                  const Text('Nearby IRS Offices', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.ink)),
                  IconButton(
                    onPressed: () => controller.triggerAction('Share', 'Sharing nearby IRS offices...'),
                    icon: const Icon(Icons.share_outlined, size: 20, color: AppColors.ink),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 290,
              width: double.infinity,
              child: Image.asset(AppAssets.irsMap, fit: BoxFit.cover),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                children: [
                  const Text('3 Results Near You', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink)),
                  const SizedBox(height: 12),
                  for (final office in controller.nearbyOffices) ...[
                    _officeCard(office, () => controller.openOfficeDetails(office)),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: () => controller.triggerAction('Map', 'Showing all IRS offices on map.'),
                      icon: const Icon(Icons.map_outlined, size: 18, color: AppColors.cyan),
                      label: const Text('View on Map', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.cyan)),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFFE1F4F7),
                        side: const BorderSide(color: Color(0xFFBCE6EE)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _officeCard(IrsOfficeModel office, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(office.imageAsset, width: 76, height: 68, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(office.name, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.ink)),
                  const SizedBox(height: 4),
                  Text(office.address, style: const TextStyle(fontSize: 11.5, color: AppColors.grey)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 13, color: AppColors.cyan),
                      const SizedBox(width: 4),
                      Text(office.distance, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: AppColors.cyan)),
                    ],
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
