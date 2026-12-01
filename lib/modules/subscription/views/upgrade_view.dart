import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/subscription_controller.dart';
import '../widgets/plan_toggle_header.dart';
import '../widgets/subscription_plan_card.dart';
import '../widgets/subscription_request_state.dart';

class UpgradeView extends StatelessWidget {
  const UpgradeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SubscriptionController>(
      builder: (controller) {
        final plan = controller.premiumPlan;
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
                padding: const EdgeInsets.fromLTRB(20, 36, 20, 24),
                child: Column(
                  children: [
                    PlanToggleHeader(
                      title: 'Unlock Premium\nFeatures',
                      subtitle: 'Upgrade for a personalized experience.',
                      isAnnual: controller.isAnnual,
                      onToggle: controller.setBillingCycle,
                    ),
                    const SizedBox(height: 28),
                    if (plan == null)
                      SubscriptionRequestState(
                        isLoading: controller.isLoadingPlans,
                        message: controller.plansError ?? 'No plans are available.',
                        onRetry: controller.fetchPlans,
                        darkBackground: true,
                      )
                    else
                      SubscriptionPlanCard(
                        title: plan.name,
                        price: plan.priceFor(controller.isAnnual).isEmpty
                            ? '—'
                            : plan.priceFor(controller.isAnnual),
                        period: plan.periodLabel,
                        features: plan.features,
                      ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: plan == null ? null : controller.subscribeNow,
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
                    Center(
                      child: TextButton(
                        onPressed: () => Get.back(),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.white),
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
}
