import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../ai_chat/services/ai_chat_service.dart';
import '../models/chat_history_item.dart';
import '../widgets/delete_chat_dialog.dart';

mixin ChatHistoryMutationsMixin on GetxController {
  AiChatService get chatApi;
  List<ChatHistoryItem> get items;
  bool get isPreviewingDelete;
  set isPreviewingDelete(bool value);
  Future<void> fetchChats();

  void confirmDeleteItem(ChatHistoryItem item) {
    Get.dialog(
      DeleteChatDialog(
        title: 'Delete this chat?',
        message: '"${item.title}" will be removed from your history.',
        onDelete: () => _deleteChat(item),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.42),
    );
  }

  Future<void> _deleteChat(ChatHistoryItem item) async {
    try {
      final response = await chatApi.deleteChat(item.id);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not delete this chat.'
              : response.message,
        );
      }
      Get.back();
      await fetchChats();
      AppSnackbar.showSuccess(title: 'Chat History', message: 'Chat deleted.');
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Chat History', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'Chat History',
        message: 'Could not delete this chat. Please try again.',
      );
    }
  }

  Future<void> confirmDeleteOlderChats() async {
    if (isPreviewingDelete) return;
    isPreviewingDelete = true;
    update();
    try {
      final response = await chatApi.previewDeleteOlder();
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not check older chats.'
              : response.message,
        );
      }
      final previewItems = response.data is List
          ? response.data as List
          : const [];
      Map<String, dynamic>? preview;
      for (final item in previewItems.whereType<Map<String, dynamic>>()) {
        if (item['olderThanDays'] == 30) {
          preview = item;
          break;
        }
      }
      final count = preview?['count'] is num
          ? (preview!['count'] as num).toInt()
          : 0;
      if (count == 0) {
        AppSnackbar.showSuccess(
          title: 'Chat History',
          message: 'No chats older than 30 days.',
        );
        return;
      }
      Get.dialog(
        DeleteChatDialog(
          title: 'Delete older chats?',
          message: 'This will delete $count chats older than 30 days.',
          onDelete: () => _deleteOlderChats(30),
        ),
        barrierColor: Colors.black.withValues(alpha: 0.42),
      );
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Chat History', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'Chat History',
        message: 'Could not check older chats. Please try again.',
      );
    } finally {
      isPreviewingDelete = false;
      update();
    }
  }

  Future<void> _deleteOlderChats(int days) async {
    try {
      final response = await chatApi.deleteOlderChats(days);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not delete older chats.'
              : response.message,
        );
      }
      Get.back();
      await fetchChats();
      AppSnackbar.showSuccess(
        title: 'Chat History',
        message: response.message.isEmpty
            ? 'Older chats deleted.'
            : response.message,
      );
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Chat History', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'Chat History',
        message: 'Could not delete older chats. Please try again.',
      );
    }
  }
}
