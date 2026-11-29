import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';

class SubscriptionController extends GetxController {
  bool isAnnual = false;
  int selectedPlanIndex = 1; // 0 = Free (£0.00), 1 = Premium (£14.99)

  String get premiumPrice => isAnnual ? '£119.99' : '£14.99';
  String get periodLabel => isAnnual ? 'Annual' : 'Monthly';

  void setBillingCycle(bool annual) {
    if (isAnnual == annual) return;
    isAnnual = annual;
    update();
  }

  void selectPlan(int index) {
    if (selectedPlanIndex == index) return;
    selectedPlanIndex = index;
    update();
  }

  void openChooseSubscription() => Get.toNamed(AppRoutes.chooseSubscription);

  void subscribeNow() {
    final planName = selectedPlanIndex == 0 ? 'Free Plan' : 'Premium $periodLabel';
    AppSnackbar.showSuccess(
      title: 'Subscription',
      message: '$planName activated successfully!',
    );
    Get.back();
  }

  void cancelSubscription() {
    AppSnackbar.showError(
      title: 'Subscription',
      message: 'Subscription cancellation requested.',
    );
  }

  void restorePurchases() {
    AppSnackbar.showSuccess(
      title: 'Restore Purchases',
      message: 'Your purchases have been restored.',
    );
  }
}
