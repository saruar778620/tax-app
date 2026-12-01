import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class FaxService {
  const FaxService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> sendFax({
    required String documentId,
    required String recipientName,
    required String faxNumber,
    String? note,
  }) {
    return apiClient.post(
      ApiEndpoints.faxes,
      body: {
        'documentId': documentId,
        'recipientName': recipientName,
        'faxNumber': faxNumber,
        if (note != null && note.isNotEmpty) 'note': note,
      },
    );
  }

  Future<ApiResponse> getFaxes({
    String status = 'all',
    int page = 1,
    int limit = 20,
  }) {
    return apiClient.get(
      ApiEndpoints.faxes,
      queryParams: {'status': status, 'page': page, 'limit': limit},
    );
  }

  Future<ApiResponse> getFax(String id) => apiClient.get(ApiEndpoints.fax(id));

  Future<ApiResponse> retryFax(String id, {String? faxNumber}) {
    return apiClient.post(
      ApiEndpoints.retryFax(id),
      body: {
        if (faxNumber != null && faxNumber.isNotEmpty) 'faxNumber': faxNumber,
      },
    );
  }
}
