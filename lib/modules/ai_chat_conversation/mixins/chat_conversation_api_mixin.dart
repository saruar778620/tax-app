import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../ai_chat/services/ai_chat_service.dart';
import '../models/chat_api_models.dart';
import '../models/chat_message_model.dart';

mixin ChatConversationApiMixin on GetxController {
  AiChatService get chatApi;
  List<ChatMessageModel> get messages;
  List<String> get suggestions;
  String? get chatId;
  set chatId(String? value);
  String? get loadError;
  set loadError(String? value);
  bool get isLoadingConversation;
  set isLoadingConversation(bool value);
  bool get isLoadingSuggestions;
  set isLoadingSuggestions(bool value);

  void applyChatPayload(ChatApiPayload payload);
  void handleChatError(ApiException error);

  Future<void> fetchSuggestions() async {
    isLoadingSuggestions = true;
    update();
    try {
      final response = await chatApi.getSuggestions();
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load chat suggestions.'
              : response.message,
        );
      }
      final data = AiChatSuggestionsModel.fromJson(response.data);
      suggestions
        ..clear()
        ..addAll(data.questions);
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'AI Chat', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'AI Chat',
        message: 'Could not load suggestions. Please try again.',
      );
    } finally {
      isLoadingSuggestions = false;
      update();
    }
  }

  Future<void> fetchConversation() async {
    final id = chatId;
    if (id == null || id.isEmpty || isLoadingConversation) return;
    isLoadingConversation = true;
    loadError = null;
    update();
    try {
      final response = await chatApi.getChat(id);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load this conversation.'
              : response.message,
        );
      }
      applyChatPayload(ChatApiPayload.fromConversation(response.data));
    } on ApiException catch (error) {
      loadError = error.message;
    } catch (_) {
      loadError = 'Could not load this conversation. Please try again.';
    } finally {
      isLoadingConversation = false;
      update();
    }
  }

  Future<void> retryMessage(ChatMessageModel message) async {
    final id = chatId;
    if (id == null || message.id.isEmpty || !message.isFailed) return;
    try {
      final response = await chatApi.retryMessage(id, message.id);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not retry this response.'
              : response.message,
        );
      }
      final payload = ChatApiPayload.fromMessageResponse(response.data);
      ChatMessageModel? replacement;
      for (final item in payload.messages) {
        if (!item.isUser) replacement = item;
      }
      if (replacement != null) {
        final index = messages.indexWhere((item) => item.id == message.id);
        if (index >= 0) {
          messages[index] = replacement;
        } else {
          messages.add(replacement);
        }
      }
      update();
    } on ApiException catch (error) {
      handleChatError(error);
    } catch (_) {
      AppSnackbar.showError(
        title: 'AI Chat',
        message: 'Could not retry this response. Please try again.',
      );
    }
  }

  Future<void> sendFeedback(ChatMessageModel message, String? value) async {
    final id = chatId;
    if (id == null || message.id.isEmpty) return;
    try {
      final response = await chatApi.sendFeedback(id, message.id, value);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not save feedback.'
              : response.message,
        );
      }
      final index = messages.indexWhere((item) => item.id == message.id);
      if (index >= 0) {
        messages[index] = message.copyWith(
          feedback: value,
          clearFeedback: value == null,
        );
      }
      update();
    } on ApiException catch (error) {
      handleChatError(error);
    } catch (_) {
      AppSnackbar.showError(
        title: 'AI Chat',
        message: 'Could not save feedback. Please try again.',
      );
    }
  }
}
