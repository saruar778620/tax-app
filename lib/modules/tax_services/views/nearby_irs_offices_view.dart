import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/tax_services_controller.dart';
import '../widgets/full_screen_irs_office_map_view.dart';
import '../widgets/irs_office_map.dart';
import '../widgets/irs_office_result_card.dart';

class NearbyIrsOfficesView extends StatelessWidget {
  const NearbyIrsOfficesView({super.key});

  @override
  Widget build(BuildContext context) {
    final mapHeight = (MediaQuery.sizeOf(context).height * 0.34)
        .clamp(230.0, 320.0)
        .toDouble();
    return GetBuilder<TaxServicesController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppColors.white,
          body: SafeArea(
            child: Column(
              children: [
                _header(controller),
                SizedBox(
                  height: mapHeight,
                  width: double.infinity,
                  child: IrsOfficeMap(
                    offices: controller.nearbyOffices,
                    onOfficeTap: controller.openOfficeDetails,
                  ),
                ),
                Expanded(child: _buildResults(controller)),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              child: SizedBox(
                height: 44,
                child: ElevatedButton.icon(
                  onPressed: controller.nearbyOffices.isEmpty
                      ? null
                      : () => Get.to(
                          () => FullScreenIrsOfficeMapView(
                            offices: controller.nearbyOffices,
                            onOfficeTap: controller.openOfficeDetails,
                          ),
                        ),
                  icon: const Icon(Icons.map_outlined, size: 18),
                  label: const Text('View on Map'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDFF5F6),
                    foregroundColor: const Color(0xFF087C80),
                    disabledBackgroundColor: const Color(0xFFEAF2F2),
                    disabledForegroundColor: AppColors.grey,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _header(TaxServicesController controller) {
    return SizedBox(
      height: 54,
      child: Row(
        children: [
          IconButton(
            onPressed: Get.back,
            icon: const Icon(Icons.chevron_left, color: AppColors.ink),
          ),
          const Expanded(
            child: Text(
              'Nearby IRS Offices',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
          IconButton(
            onPressed: controller.shareNearbyOffices,
            icon: const Icon(Icons.share_outlined, color: AppColors.ink),
          ),
        ],
      ),
    );
  }

  Widget _buildResults(TaxServicesController controller) {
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
          'No IRS offices found near your location in this state.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.grey),
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            '${offices.length} IRS Offices in ${controller.selectedOfficeState}',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
        ),
        for (final office in offices) ...[
          IrsOfficeResultCard(
            office: office,
            onTap: () => controller.openOfficeDetails(office),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}
