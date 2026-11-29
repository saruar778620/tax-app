import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/chat_history_item.dart';
import '../widgets/delete_chat_dialog.dart';

class ChatHistoryController extends GetxController {
  int selectedFilterIndex = 0;
  String searchQuery = '';

  final List<String> filters = const [
    'All',
    'Today',
    'This Week',
    'This Month',
  ];

  List<ChatHistoryItem> items = [
    const ChatHistoryItem(
      id: '1',
      title: 'Income Tax Calculation',
      subtitle: "Here's how to calculate your income tax..",
      timeAgo: '26 minutes',
      period: 'Today',
    ),
    const ChatHistoryItem(
      id: '2',
      title: 'Home office deduction',
      subtitle: 'You can deduct a portion of...',
      timeAgo: '2 h',
      period: 'Today',
    ),
    const ChatHistoryItem(
      id: '3',
      title: 'Income Tax Calculation',
      subtitle: "Here's how to calculate your income tax..",
      timeAgo: '26 minutes',
      period: 'This Week',
    ),
    const ChatHistoryItem(
      id: '4',
      title: 'Income Tax Calculation',
      subtitle: "Here's how to calculate your income tax..",
      timeAgo: '26 minutes',
      period: 'This Week',
    ),
    const ChatHistoryItem(
      id: '5',
      title: 'Income Tax Calculation',
      subtitle: "Here's how to calculate your income tax..",
      timeAgo: '26 minutes',
      period: 'This Month',
    ),
  ];

  List<ChatHistoryItem> get filteredItems {
    var list = selectedFilterIndex == 0
        ? items
        : items
            .where((item) => item.period == filters[selectedFilterIndex])
            .toList();

    final query = searchQuery.trim().toLowerCase();
    if (query.isNotEmpty) {
      list = list.where((item) {
        return item.title.toLowerCase().contains(query) ||
            item.subtitle.toLowerCase().contains(query);
      }).toList();
    }
    return list;
  }

  void selectFilter(int index) {
    if (selectedFilterIndex == index) return;
    selectedFilterIndex = index;
    update();
  }

  void updateSearch(String value) {
    searchQuery = value;
    update();
  }

  void openConversation(ChatHistoryItem item) {
    Get.toNamed(AppRoutes.aiChatConversation, arguments: item.title);
  }

  void confirmDeleteItem(ChatHistoryItem item) {
    Get.dialog(
      DeleteChatDialog(
        title: 'Delete this chat?',
        message:
            '"${item.title}" will be removed from your history. This can\'t be undone.',
        onDelete: () {
          items = items.where((e) => e.id != item.id).toList();
          update();
          Get.back();
          AppSnackbar.showSuccess(
            title: 'Chat History',
            message: '"${item.title}" deleted.',
          );
        },
      ),
      barrierColor: Colors.black.withValues(alpha: 0.42),
    );
  }

  void confirmDeleteOlderChats() {
    Get.dialog(
      DeleteChatDialog(
        title: 'Delete older chats?',
        message:
            'Older conversations will be removed from your history. This can\'t be undone.',
        onDelete: () {
          items = items.where((e) => e.period == 'Today').toList();
          update();
          Get.back();
          AppSnackbar.showSuccess(
            title: 'Chat History',
            message: 'Older chats deleted.',
          );
        },
      ),
      barrierColor: Colors.black.withValues(alpha: 0.42),
    );
  }
}
