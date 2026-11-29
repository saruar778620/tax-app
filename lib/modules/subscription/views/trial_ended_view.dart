import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/subscription_controller.dart';
import '../widgets/trial_ended_widgets.dart';

class TrialEndedView extends StatelessWidget {
  const TrialEndedView({super.key});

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
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: () => Get.back(),
                        borderRadius: BorderRadius.circular(999),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: const BoxDecoration(
                            color: Color(0x28FFFFFF),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 18,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ),
                    Image.asset(AppAssets.kingCrown, width: 76, height: 76),
                    const SizedBox(height: 14),
                    const Text(
                      'Your free trial has ended',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Subscribe to keep unlimited AI tax answers,\npremium resources and fax sending.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.45,
                        color: Color(0xFFD0E7EE),
                      ),
                    ),
                    const SizedBox(height: 18),
                    TrialBillingToggle(
                      isAnnual: controller.isAnnual,
                      onToggle: controller.setBillingCycle,
                    ),
                    const SizedBox(height: 20),
                    TrialRadioPlanCard(
                      title: 'Premium Monthly',
                      subtitle: 'Billed monthly · cancel anytime',
                      price: '\$14.99',
                      selected: !controller.isAnnual,
                      onTap: () => controller.setBillingCycle(false),
                    ),
                    const SizedBox(height: 12),
                    TrialRadioPlanCard(
                      title: 'Premium Annual',
                      subtitle: '\$12.50/month billed yearly',
                      price: '\$149.99',
                      selected: controller.isAnnual,
                      onTap: () => controller.setBillingCycle(true),
                    ),
                    const SizedBox(height: 20),
                    _buildFeatures(),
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
                    const SizedBox(height: 16),
                    _buildFooterLinks(controller),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFeatures() {
    const features = [
      'Unlimited AI tax chat',
      'Premium articles & resources',
      'Send faxes to the IRS',
    ];
    return Column(
      children: [
        for (int i = 0; i < features.length; i++) ...[
          Row(
            children: [
              const Icon(Icons.check_circle, size: 18, color: Color(0xFF3FD08B)),
              const SizedBox(width: 10),
              Text(
                features[i],
                style: const TextStyle(fontSize: 13.5, color: AppColors.white),
              ),
            ],
          ),
          if (i < features.length - 1) const SizedBox(height: 10),
        ],
      ],
    );
  }

  Widget _buildFooterLinks(SubscriptionController controller) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: controller.restorePurchases,
          child: const Text(
            'Restore Purchases',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.terms),
          child: const Text(
            'Terms',
            style: TextStyle(fontSize: 12, color: Color(0xFFCDE9F3)),
          ),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.privacy),
          child: const Text(
            'Privacy',
            style: TextStyle(fontSize: 12, color: Color(0xFFCDE9F3)),
          ),
        ),
      ],
    );
  }
}
