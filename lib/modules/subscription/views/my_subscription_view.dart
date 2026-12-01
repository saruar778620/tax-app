import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/subscription_controller.dart';
import '../widgets/my_subscription_cards.dart';
import '../widgets/subscription_request_state.dart';

class MySubscriptionView extends StatelessWidget {
  const MySubscriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SubscriptionController>(
      builder: (controller) {
        final subscription = controller.currentSubscription;
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              if (subscription == null && controller.isLoadingSubscription)
                const SubscriptionRequestState(
                  isLoading: true,
                  message: null,
                  onRetry: _noop,
                )
              else if (subscription == null && controller.subscriptionError != null)
                SubscriptionRequestState(
                  isLoading: false,
                  message: controller.subscriptionError,
                  onRetry: controller.fetchSubscription,
                )
              else if (subscription != null)
                SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                    child: Column(
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 18),
                        ActivePlanCard(subscription: subscription),
                        const SizedBox(height: 16),
                        BillingDetailsCard(subscription: subscription),
                        const SizedBox(height: 18),
                        _pillButton(
                          label: 'Change Plan',
                          textColor: AppColors.ink,
                          onTap: controller.openChooseSubscription,
                        ),
                        const SizedBox(height: 12),
                        _pillButton(
                          label: 'Cancel Subscription',
                          textColor: AppColors.error,
                          borderColor: const Color(0xFFF3BABA),
                          onTap: controller.cancelSubscription,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Manage cancellation in your app store subscription settings.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11.5,
                            height: 1.45,
                            color: AppColors.grey,
                          ),
                        ),
                        const SizedBox(height: 18),
                        TextButton(
                          onPressed: controller.isRestoring
                              ? null
                              : controller.restorePurchases,
                          child: Text(controller.isRestoring
                              ? 'Restoring purchases...'
                              : 'Restore Purchases'),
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

  static void _noop() {}

  Widget _buildHeader() {
    return Row(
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
        const SizedBox(width: 14),
        const Text(
          'My Subscription',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink),
        ),
      ],
    );
  }

  Widget _pillButton({
    required String label,
    required Color textColor,
    required VoidCallback onTap,
    Color borderColor = AppColors.border,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.white,
          side: BorderSide(color: borderColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: textColor),
        ),
      ),
    );
  }
}
