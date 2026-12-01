import 'package:dio/dio.dart';

import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class HelpContentService {
  const HelpContentService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> getFaqCategories() =>
      apiClient.get(ApiEndpoints.faqCategories);

  Future<ApiResponse> getFaqs({
    String? categoryId,
    String? search,
  }) {
    return apiClient.get(
      ApiEndpoints.faqs,
      queryParams: {
        if (categoryId != null && categoryId.isNotEmpty) 'category': categoryId,
        if (search != null && search.isNotEmpty) 'search': search,
      },
    );
  }

  Future<ApiResponse> getSupportTopics() =>
      apiClient.get(ApiEndpoints.supportTopics);

  Future<ApiResponse> createSupportTicket({
    required String topic,
    required String email,
    required String message,
  }) {
    return apiClient.upload(
      ApiEndpoints.supportTickets,
      formData: FormData.fromMap({
        'topic': topic,
        'email': email,
        'message': message,
      }),
    );
  }

  Future<ApiResponse> getTerms() => apiClient.get(ApiEndpoints.contentTerms);

  Future<ApiResponse> getPrivacy() =>
      apiClient.get(ApiEndpoints.contentPrivacy);

  Future<ApiResponse> getAiDisclaimer() =>
      apiClient.get(ApiEndpoints.contentAiDisclaimer);
}
