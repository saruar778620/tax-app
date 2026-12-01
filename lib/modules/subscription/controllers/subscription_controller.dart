import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/subscription_models.dart';
import '../services/subscription_service.dart';

class SubscriptionController extends GetxController {
  final SubscriptionService _service = Get.find<SubscriptionService>();

  final List<SubscriptionPlanModel> plans = [];
  CurrentSubscriptionModel? currentSubscription;
  bool isAnnual = false;
  int selectedPlanIndex = 0;
  bool isLoadingPlans = false;
  bool isLoadingSubscription = false;
  bool isRestoring = false;
  String? plansError;
  String? subscriptionError;

  String get periodLabel => isAnnual ? 'Annual' : 'Monthly';
  SubscriptionPlanModel? get selectedPlan =>
      selectedPlanIndex >= 0 && selectedPlanIndex < plans.length
          ? plans[selectedPlanIndex]
          : null;

  List<int> get visiblePlanIndices {
    final hasCyclePlans = plans.any((plan) => plan.hasCycle);
    return [
      for (int index = 0; index < plans.length; index++)
        if (!hasCyclePlans ||
            !plans[index].hasCycle ||
            plans[index].isAnnual == isAnnual)
          index,
    ];
  }

  SubscriptionPlanModel? get premiumPlan {
    for (final index in visiblePlanIndices) {
      final plan = plans[index];
      final name = '${plan.name} ${plan.key}'.toLowerCase();
      if (name.contains('premium')) return plan;
    }
    for (final index in visiblePlanIndices) {
      final plan = plans[index];
      final name = '${plan.name} ${plan.key}'.toLowerCase();
      if (!name.contains('free') && plan.priceFor(isAnnual).isNotEmpty) {
        return plan;
      }
    }
    return null;
  }

  String get premiumPrice => premiumPlan?.priceFor(isAnnual) ?? '—';

  @override
  void onInit() {
    super.onInit();
    fetchPlans();
    fetchSubscription();
  }

  Future<void> fetchPlans() async {
    if (isLoadingPlans) return;
    isLoadingPlans = true;
    plansError = null;
    update();
    try {
      final response = await _service.getPlans();
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty ? 'Unable to load plans.' : response.message,
        );
      }
      final payload = response.data;
      final rawPlans = payload is List
          ? payload
          : payload is Map<String, dynamic>
              ? (payload['plans'] ?? payload['items'] ?? const []) as List
              : const [];
      plans
        ..clear()
        ..addAll(rawPlans
            .whereType<Map<String, dynamic>>()
            .map(SubscriptionPlanModel.fromJson));
      if (selectedPlanIndex >= plans.length) selectedPlanIndex = 0;
    } on ApiException catch (error) {
      plansError = error.message;
    } catch (_) {
      plansError = 'Unable to load plans. Please try again.';
    } finally {
      isLoadingPlans = false;
      update();
    }
  }

  Future<void> fetchSubscription() async {
    if (isLoadingSubscription) return;
    isLoadingSubscription = true;
    subscriptionError = null;
    update();
    try {
      final response = await _service.getSubscription();
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Unable to load your subscription.'
              : response.message,
        );
      }
      currentSubscription = CurrentSubscriptionModel.fromResponse(response.data);
    } on ApiException catch (error) {
      subscriptionError = error.message;
    } catch (_) {
      subscriptionError = 'Unable to load your subscription. Please try again.';
    } finally {
      isLoadingSubscription = false;
      update();
    }
  }

  Future<void> restorePurchases() async {
    if (isRestoring) return;
    isRestoring = true;
    update();
    try {
      final response = await _service.restorePurchases();
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Purchase restore is not available yet.'
              : response.message,
        );
      }
      AppSnackbar.showSuccess(
        title: 'Restore Purchases',
        message: response.message.isEmpty ? 'Purchases restored.' : response.message,
      );
      await fetchSubscription();
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Restore Purchases', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'Restore Purchases',
        message: 'Unable to restore purchases. Please try again.',
      );
    } finally {
      isRestoring = false;
      update();
    }
  }

  void setBillingCycle(bool annual) {
    if (isAnnual == annual) return;
    isAnnual = annual;
    final visible = visiblePlanIndices;
    if (visible.isNotEmpty && !visible.contains(selectedPlanIndex)) {
      selectedPlanIndex = visible.first;
    }
    update();
  }

  void selectPlan(int index) {
    if (index < 0 || index >= plans.length || selectedPlanIndex == index) return;
    selectedPlanIndex = index;
    update();
  }

  void openChooseSubscription() => Get.toNamed(AppRoutes.chooseSubscription);

  void subscribeNow() {
    AppSnackbar.showError(
      title: 'Subscription',
      message: 'The store purchase flow is not connected yet.',
    );
  }

  void cancelSubscription() {
    AppSnackbar.showError(
      title: 'Subscription',
      message: 'Cancel from your app store subscription settings.',
    );
  }
}
