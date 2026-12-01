import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/tax_services_controller.dart';
import '../widgets/tax_services_widgets.dart';

class FindIrsOfficesView extends StatelessWidget {
  const FindIrsOfficesView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaxServicesController>(
      builder: (controller) {
        final states = controller.officeStates;
        final selected = states.contains(controller.selectedOfficeState)
            ? controller.selectedOfficeState
            : null;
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
                      const TaxServiceHeader(title: 'Find IRS Offices'),
                      const SizedBox(height: 20),
                      const Text(
                        'Find offices by state',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Choose a state to view available IRS offices.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.grey,
                        ),
                      ),
                      const SizedBox(height: 18),
                      TextField(
                        onChanged: controller.updateStateSearch,
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: 'Search states...',
                          prefixIcon: const Icon(
                            Icons.search,
                            size: 18,
                            color: AppColors.grey,
                          ),
                          filled: true,
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: selected,
                        items: states
                            .map(
                              (state) => DropdownMenuItem(
                                value: state,
                                child: Text(state),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.setSelectedOfficeState(value);
                          }
                        },
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: controller.isLoadingStates
                              ? 'Loading states...'
                              : 'Select a state',
                          filled: true,
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      if (controller.statesError != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          controller.statesError!,
                          style: const TextStyle(color: AppColors.error),
                        ),
                        TextButton(
                          onPressed: () =>
                              controller.fetchStates(controller.stateSearchQuery),
                          child: const Text('Retry'),
                        ),
                      ],
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: controller.isLoadingOffices ||
                                  selected == null
                              ? null
                              : controller.openNearbyOffices,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: controller.isLoadingOffices
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.white,
                                  ),
                                )
                              : const Text(
                                  'Find Offices',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                  ),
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
      },
    );
  }
}
