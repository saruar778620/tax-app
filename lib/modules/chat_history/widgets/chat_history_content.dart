import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../controllers/chat_history_controller.dart';
import 'chat_history_card.dart';

class ChatHistoryContent extends StatelessWidget {
  const ChatHistoryContent({super.key, required this.controller});

  final ChatHistoryController controller;

  @override
  Widget build(BuildContext context) {
    final items = controller.filteredItems;
    if (controller.isLoading && items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.loadError != null && items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              controller.loadError!,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.grey),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: controller.fetchChats,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    if (items.isEmpty) {
      return const Center(
        child: Text(
          'No conversations found.',
          style: TextStyle(color: AppColors.grey),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, index) {
        final item = items[index];
        return ChatHistoryCard(
          item: item,
          onTap: () => controller.openConversation(item),
          onDeleteSwipe: () => controller.confirmDeleteItem(item),
        );
      },
    );
  }
}
