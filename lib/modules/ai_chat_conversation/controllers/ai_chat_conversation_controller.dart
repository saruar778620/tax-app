import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../../ai_chat/services/ai_chat_service.dart';
import '../mixins/chat_conversation_api_mixin.dart';
import '../models/chat_api_models.dart';
import '../models/chat_message_model.dart';
import '../widgets/out_of_credits_dialog.dart';

class AiChatConversationController extends GetxController
    with ChatConversationApiMixin {
  final AiChatService _service = Get.find<AiChatService>();
  final TextEditingController messageController = TextEditingController();
  @override
  final List<ChatMessageModel> messages = [];
  @override
  final List<String> suggestions = [];

  String userName = 'there';
  @override
  String? chatId;
  String? chatTitle;
  @override
  String? loadError;
  int? remainingCredits;
  bool unlimitedChats = false;
  @override
  bool isLoadingConversation = false;
  @override
  bool isLoadingSuggestions = false;
  bool isSending = false;

  @override
  AiChatService get chatApi => _service;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    String? initialQuestion;
    if (arguments is Map) {
      chatId = arguments['chatId']?.toString();
      chatTitle = arguments['title']?.toString();
      initialQuestion = arguments['initialQuestion']?.toString();
    } else if (arguments is String) {
      initialQuestion = arguments;
    }
    if (chatId != null && chatId!.isNotEmpty) {
      fetchConversation();
    } else {
      fetchSuggestions();
      if (initialQuestion != null && initialQuestion.trim().isNotEmpty) {
        sendMessage(initialQuestion.trim());
      }
    }
  }

  Future<void> sendMessage([String? overrideText]) async {
    final text = (overrideText ?? messageController.text).trim();
    if (text.isEmpty || isSending) return;
    if (!unlimitedChats && remainingCredits != null && remainingCredits! <= 0) {
      showOutOfCreditsDialog();
      return;
    }

    isSending = true;
    loadError = null;
    final pendingId = DateTime.now().microsecondsSinceEpoch.toString();
    final pending = ChatMessageModel(
      id: pendingId,
      text: text,
      isUser: true,
      status: 'sending',
    );
    messages.add(pending);
    messageController.clear();
    update();

    try {
      final isNewChat = chatId == null || chatId!.isEmpty;
      final response = isNewChat
          ? await _service.startChat(message: text)
          : await _service.sendMessage(chatId!, text);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not send your message.'
              : response.message,
        );
      }
      final payload = ChatApiPayload.fromMessageResponse(response.data);
      if (isNewChat && (payload.chatId == null || payload.chatId!.isEmpty)) {
        throw const FormatException('The API did not return a chat ID.');
      }
      messages.removeWhere((message) => message.id == pendingId);
      final messagePosition = messages.length;
      applyChatPayload(payload);
      if (!payload.messages.any((message) => message.isUser)) {
        messages.insert(
          messagePosition.clamp(0, messages.length).toInt(),
          pending.copyWith(status: 'complete'),
        );
      }
      _showFailedAnswerIfNeeded();
    } on ApiException catch (error) {
      messages.removeWhere((message) => message.id == pendingId);
      messageController.text = text;
      handleChatError(error);
    } catch (_) {
      messages.removeWhere((message) => message.id == pendingId);
      messageController.text = text;
      AppSnackbar.showError(
        title: 'AI Chat',
        message: 'Could not send your message. Please try again.',
      );
    } finally {
      isSending = false;
      update();
    }
  }

  @override
  void applyChatPayload(ChatApiPayload payload) {
    chatId = payload.chatId ?? chatId;
    chatTitle = payload.title ?? chatTitle;
    for (final message in payload.messages) {
      final exists = message.id.isEmpty
          ? messages.any(
              (item) =>
                  item.id.isEmpty &&
                  item.isUser == message.isUser &&
                  item.text == message.text,
            )
          : messages.any((item) => item.id == message.id);
      if (!exists) messages.add(message);
    }
    unlimitedChats = payload.usage['unlimited'] == true;
    final left = payload.usage['chatsLeft'] ?? payload.usage['remaining'];
    if (left is num) remainingCredits = left.toInt();
    if (left is String) remainingCredits = int.tryParse(left);
  }

  void _showFailedAnswerIfNeeded() {
    if (messages.isEmpty || messages.last.isUser || !messages.last.isFailed) {
      return;
    }
    AppSnackbar.showError(
      title: 'AI Chat',
      message: 'The AI could not answer. You can retry the response.',
    );
  }

  @override
  void handleChatError(ApiException error) {
    if (error.errorCode?.toUpperCase() == 'CHAT_LIMIT_REACHED' ||
        error.statusCode == 402) {
      showOutOfCreditsDialog();
    } else {
      AppSnackbar.showError(title: 'AI Chat', message: error.message);
    }
  }

  void selectSuggestion(String text) {
    messageController.text = text;
    update();
  }

  void startFreshChat() {
    chatId = null;
    chatTitle = null;
    messages.clear();
    messageController.clear();
    loadError = null;
    update();
    fetchSuggestions();
  }

  void showOutOfCreditsDialog() {
    Get.dialog(
      OutOfCreditsDialog(
        onUpgrade: () {
          Get.back();
          Get.toNamed(AppRoutes.upgrade);
        },
      ),
      barrierColor: Colors.black.withValues(alpha: 0.2),
    );
  }

  void openHistory() => Get.toNamed(AppRoutes.chatHistory);

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
