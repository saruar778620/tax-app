import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class NotificationsService {
  const NotificationsService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> getNotifications({
    String type = 'all',
    int page = 1,
    int limit = 20,
  }) {
    return apiClient.get(
      ApiEndpoints.notifications,
      queryParams: {'type': type, 'page': page, 'limit': limit},
    );
  }

  Future<ApiResponse> markAsRead(String id) =>
      apiClient.patch(ApiEndpoints.markNotificationRead(id));

  Future<ApiResponse> markAllAsRead() =>
      apiClient.post(ApiEndpoints.markAllNotificationsRead);
}
