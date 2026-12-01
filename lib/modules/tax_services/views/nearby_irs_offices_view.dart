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
    return GetBuilder<TaxServicesController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColors.white,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => Get.back(),
                        icon: const Icon(Icons.chevron_left),
                      ),
                      const Expanded(
                        child: Text(
                          'IRS Offices',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: Image.asset(AppAssets.irsMap, fit: BoxFit.cover),
                ),
                Expanded(child: _buildContent(controller)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(TaxServicesController controller) {
    final offices = controller.nearbyOffices;
    if (controller.isLoadingOffices && offices.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.officesError != null && offices.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                controller.officesError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.grey),
              ),
              TextButton(
                onPressed: controller.fetchNearbyOffices,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }
    if (offices.isEmpty) {
      return const Center(
        child: Text(
          'No IRS offices found for this state.',
          style: TextStyle(color: AppColors.grey),
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      children: [
        Text(
          '${offices.length} IRS offices',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 12),
        for (final office in offices) ...[
          _officeCard(office, () => controller.openOfficeDetails(office)),
          const SizedBox(height: 10),
        ],
      ],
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
              child: office.imageUrl.isEmpty
                  ? Image.asset(
                      office.imageAsset,
                      width: 76,
                      height: 68,
                      fit: BoxFit.cover,
                    )
                  : Image.network(
                      office.imageUrl,
                      width: 76,
                      height: 68,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Image.asset(
                        office.imageAsset,
                        width: 76,
                        height: 68,
                        fit: BoxFit.cover,
                      ),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    office.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    office.address,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.grey,
                    ),
                  ),
                  if (office.distance.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      office.distance,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.cyan,
                      ),
                    ),
                  ],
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
