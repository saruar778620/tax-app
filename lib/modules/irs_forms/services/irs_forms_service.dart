import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class IrsFormsService {
  const IrsFormsService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> getForms({String? category, String? search}) {
    return apiClient.get(
      ApiEndpoints.forms,
      queryParams: {
        if (category != null && category.isNotEmpty) 'category': category,
        if (search != null && search.isNotEmpty) 'search': search,
      },
    );
  }

  Future<ApiResponse> getForm(String id) =>
      apiClient.get(ApiEndpoints.form(id));

  Future<ApiResponse> saveForm(String id, {String category = 'other'}) {
    return apiClient.post(
      ApiEndpoints.saveForm(id),
      body: {'category': category},
    );
  }
}
