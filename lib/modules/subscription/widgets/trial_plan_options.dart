import 'package:flutter/material.dart';

import '../controllers/subscription_controller.dart';
import 'subscription_request_state.dart';
import 'trial_ended_widgets.dart';

class TrialPlanOptions extends StatelessWidget {
  const TrialPlanOptions({super.key, required this.controller});

  final SubscriptionController controller;

  @override
  Widget build(BuildContext context) {
    if (controller.isLoadingPlans && controller.plans.isEmpty) {
      return const SubscriptionRequestState(
        isLoading: true,
        message: null,
        onRetry: _noop,
        darkBackground: true,
      );
    }
    if (controller.plansError != null || controller.plans.isEmpty) {
      return SubscriptionRequestState(
        isLoading: false,
        message: controller.plansError ?? 'No plans are available.',
        onRetry: controller.fetchPlans,
        darkBackground: true,
      );
    }
    return Column(
      children: [
        for (int position = 0;
            position < controller.visiblePlanIndices.length;
            position++) ...[
          TrialRadioPlanCard(
            title: controller.plans[controller.visiblePlanIndices[position]].name,
            subtitle: controller.plans[controller.visiblePlanIndices[position]].periodLabel,
            price: controller.plans[controller.visiblePlanIndices[position]]
                    .priceFor(controller.isAnnual).isEmpty
                ? '—'
                : controller.plans[controller.visiblePlanIndices[position]]
                    .priceFor(controller.isAnnual),
            selected: controller.selectedPlanIndex ==
                controller.visiblePlanIndices[position],
            onTap: () => controller.selectPlan(
              controller.visiblePlanIndices[position],
            ),
          ),
          if (position < controller.visiblePlanIndices.length - 1)
            const SizedBox(height: 12),
        ],
      ],
    );
  }

  static void _noop() {}
}
