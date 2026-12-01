import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class HomeService {
  const HomeService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> fetchHome() => apiClient.get(ApiEndpoints.home);
}
