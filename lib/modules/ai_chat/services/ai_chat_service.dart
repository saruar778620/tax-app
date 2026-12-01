import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class AiChatService {
  const AiChatService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> getSuggestions() =>
      apiClient.get(ApiEndpoints.chatSuggestions);

  Future<ApiResponse> getChats({
    String range = 'all',
    int page = 1,
    int limit = 20,
    String? search,
  }) {
    return apiClient.get(
      ApiEndpoints.chats,
      queryParams: {
        'range': range,
        'page': page,
        'limit': limit,
        if (search != null && search.trim().isNotEmpty) 'search': search.trim(),
      },
    );
  }

  Future<ApiResponse> startChat({
    String? message,
    String? tool,
    String? documentId,
  }) {
    return apiClient.post(ApiEndpoints.chats, body: {
      if (message != null && message.trim().isNotEmpty)
        'message': message.trim(),
      if (tool != null && tool.isNotEmpty) 'tool': tool,
      if (documentId != null && documentId.isNotEmpty)
        'documentId': documentId,
    });
  }

  Future<ApiResponse> acceptDisclaimer() =>
      apiClient.post(ApiEndpoints.acceptAiDisclaimer);

  Future<ApiResponse> getChat(String chatId) =>
      apiClient.get(ApiEndpoints.chat(chatId));

  Future<ApiResponse> sendMessage(String chatId, String content) {
    return apiClient.post(
      ApiEndpoints.chatMessages(chatId),
      body: {'content': content},
    );
  }

  Future<ApiResponse> retryMessage(String chatId, String messageId) =>
      apiClient.post(ApiEndpoints.messageRetry(chatId, messageId));

  Future<ApiResponse> sendFeedback(
    String chatId,
    String messageId,
    String? value,
  ) {
    return apiClient.post(
      ApiEndpoints.messageFeedback(chatId, messageId),
      body: {'value': value},
    );
  }

  Future<ApiResponse> renameChat(String chatId, String title) =>
      apiClient.patch(ApiEndpoints.chat(chatId), body: {'title': title});

  Future<ApiResponse> deleteChat(String chatId) =>
      apiClient.delete(ApiEndpoints.chat(chatId));

  Future<ApiResponse> previewDeleteOlder() =>
      apiClient.get(ApiEndpoints.deleteOlderPreview);

  Future<ApiResponse> deleteOlderChats(int olderThanDays) {
    return apiClient.post(
      ApiEndpoints.deleteOlder,
      body: {'olderThanDays': olderThanDays},
    );
  }
}
