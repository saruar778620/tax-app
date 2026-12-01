import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class SubscriptionService {
  const SubscriptionService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> getPlans() => apiClient.get(ApiEndpoints.plans);

  Future<ApiResponse> getSubscription() =>
      apiClient.get(ApiEndpoints.subscription);

  Future<ApiResponse> restorePurchases() =>
      apiClient.post(ApiEndpoints.restorePurchases);
}
