import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/subscription_controller.dart';
import '../widgets/plan_toggle_header.dart';
import '../widgets/subscription_plan_card.dart';
import '../widgets/subscription_request_state.dart';

class ChooseSubscriptionView extends StatelessWidget {
  const ChooseSubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SubscriptionController>(
      builder: (controller) {
        return Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0A495C), Color(0xFF0E7490)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () => Get.back(),
                      borderRadius: BorderRadius.circular(999),
                      child: const CircleAvatar(
                        radius: 19,
                        backgroundColor: AppColors.white,
                        child: Icon(Icons.arrow_back, size: 18, color: AppColors.ink),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: PlanToggleHeader(
                        title: 'Choose\nSubscription',
                        subtitle: 'Choose your perfect subscription',
                        isAnnual: controller.isAnnual,
                        onToggle: controller.setBillingCycle,
                      ),
                    ),
                    const SizedBox(height: 22),
                    if (controller.isLoadingPlans && controller.plans.isEmpty)
                      const SubscriptionRequestState(
                        isLoading: true,
                        message: null,
                        onRetry: _noop,
                        darkBackground: true,
                      )
                    else if (controller.plansError != null || controller.plans.isEmpty)
                      SubscriptionRequestState(
                        isLoading: false,
                        message: controller.plansError ?? 'No plans are available.',
                        onRetry: controller.fetchPlans,
                        darkBackground: true,
                      )
                    else
                      for (int i = 0; i < controller.visiblePlanIndices.length; i++) ...[
                        SubscriptionPlanCard(
                          title: controller.plans[controller.visiblePlanIndices[i]].name,
                          price: controller.plans[controller.visiblePlanIndices[i]]
                                  .priceFor(controller.isAnnual).isEmpty
                              ? '—'
                              : controller.plans[controller.visiblePlanIndices[i]]
                                  .priceFor(controller.isAnnual),
                          period: controller.plans[controller.visiblePlanIndices[i]].periodLabel,
                          isSelected: controller.selectedPlanIndex ==
                              controller.visiblePlanIndices[i],
                          onTap: () => controller.selectPlan(
                            controller.visiblePlanIndices[i],
                          ),
                          features: controller.plans[controller.visiblePlanIndices[i]].features,
                        ),
                        if (i < controller.visiblePlanIndices.length - 1)
                          const SizedBox(height: 16),
                      ],
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: controller.plans.isEmpty ? null : controller.subscribeNow,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.white,
                          foregroundColor: AppColors.primary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: const Text(
                          'Subscribe Now',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  static void _noop() {}
}
