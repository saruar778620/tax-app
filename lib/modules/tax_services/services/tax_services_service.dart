import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class TaxServicesService {
  const TaxServicesService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> getIrsInfo() => apiClient.get(ApiEndpoints.irsInfo);

  Future<ApiResponse> getStates({String? search}) {
    final query = search?.trim();
    return apiClient.get(
      ApiEndpoints.taxStates,
      queryParams: query == null || query.isEmpty ? null : {'search': query},
    );
  }

  Future<ApiResponse> getState(String code) =>
      apiClient.get(ApiEndpoints.taxState(Uri.encodeComponent(code)));

  Future<ApiResponse> getOffices({
    double? latitude,
    double? longitude,
    String? state,
  }) {
    return apiClient.get(
      ApiEndpoints.taxOffices,
      queryParams: {
        if (latitude != null && longitude != null) 'lat': latitude,
        if (latitude != null && longitude != null) 'lng': longitude,
        if (state != null && state.isNotEmpty) 'state': state,
      },
    );
  }

  Future<ApiResponse> getOffice(String id) =>
      apiClient.get(ApiEndpoints.taxOffice(Uri.encodeComponent(id)));
}
