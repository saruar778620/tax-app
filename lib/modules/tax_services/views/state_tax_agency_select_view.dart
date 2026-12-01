import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/tax_services_controller.dart';
import '../models/tax_services_models.dart';
import '../widgets/tax_services_widgets.dart';

class StateTaxAgencySelectView extends StatelessWidget {
  const StateTaxAgencySelectView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaxServicesController>(
      builder: (controller) {
        final states = controller.filteredStates;
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const TaxServiceHeader(title: 'State Tax Agency'),
                          const SizedBox(height: 18),
                          const Text(
                            'Find your state agency',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Choose your state to see its tax agency and contact details.',
                            style: TextStyle(
                              fontSize: 12.5,
                              height: 1.4,
                              color: AppColors.grey,
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            onChanged: controller.updateStateSearch,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.ink,
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              hintText: 'Search state...',
                              prefixIcon: const Icon(
                                Icons.search,
                                size: 18,
                                color: AppColors.grey,
                              ),
                              filled: true,
                              fillColor: AppColors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(999),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: _buildStateList(controller, states),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStateList(
    TaxServicesController controller,
    List<StateAgencyModel> states,
  ) {
    if (controller.isLoadingStates && states.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.statesError != null && states.isEmpty) {
      return _requestState(
        controller.statesError!,
        controller.fetchStates,
      );
    }
    if (states.isEmpty) {
      return const Center(
        child: Text(
          'No state agencies found.',
          style: TextStyle(color: AppColors.grey),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      itemCount: states.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, index) => _stateCard(
        states[index],
        () => controller.openStateDetails(states[index]),
      ),
    );
  }

  Widget _requestState(String message, VoidCallback onRetry) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.grey),
            ),
            TextButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }

  Widget _stateCard(StateAgencyModel state, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.paleCyan,
              child: Text(
                state.abbr,
                style: const TextStyle(
                  color: AppColors.cyan,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    state.agencyName,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.grey),
          ],
        ),
      ),
    );
  }
}
