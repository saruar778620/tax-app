import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/subscription_controller.dart';
import '../widgets/plan_toggle_header.dart';
import '../widgets/subscription_plan_card.dart';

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
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          size: 18,
                          color: AppColors.ink,
                        ),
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
                    SubscriptionPlanCard(
                      price: '£0.00',
                      period: controller.periodLabel,
                      isSelected: controller.selectedPlanIndex == 0,
                      onTap: () => controller.selectPlan(0),
                      features: const [
                        '250 AI Chat',
                        'Access to Free Resources',
                      ],
                    ),
                    const SizedBox(height: 16),
                    SubscriptionPlanCard(
                      price: controller.premiumPrice,
                      period: controller.periodLabel,
                      isSelected: controller.selectedPlanIndex == 1,
                      onTap: () => controller.selectPlan(1),
                      features: const [
                        'Unlimited AI Chat',
                        'Access to Premium Resources',
                        'Priority Support',
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: controller.subscribeNow,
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
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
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
