import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/chat_history_controller.dart';
import '../widgets/chat_history_card.dart';

class ChatHistoryView extends StatelessWidget {
  const ChatHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatHistoryController>(
      builder: (controller) {
        final items = controller.filteredItems;
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: Column(
                  children: [
                    _buildHeader(),
                    _buildSearchBar(controller),
                    _buildFilterChips(controller),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (_, index) {
                          final item = items[index];
                          return ChatHistoryCard(
                            item: item,
                            onTap: () => controller.openConversation(item),
                            onDeleteSwipe: () =>
                                controller.confirmDeleteItem(item),
                          );
                        },
                      ),
                    ),
                    _buildDeleteOlderButton(controller),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
      child: Row(
        children: [
          InkWell(
            onTap: () => Get.back(),
            borderRadius: BorderRadius.circular(999),
            child: Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x120A2540),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(Icons.arrow_back, size: 18, color: AppColors.ink),
            ),
          ),
          const SizedBox(width: 14),
          const Text(
            'Chat History',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(ChatHistoryController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: TextField(
        onChanged: controller.updateSearch,
        style: const TextStyle(fontSize: 13, color: AppColors.ink),
        decoration: InputDecoration(
          isDense: true,
          hintText: 'Search conversations...',
          hintStyle: const TextStyle(fontSize: 13, color: AppColors.grey),
          prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.grey),
          filled: true,
          fillColor: AppColors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(999),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips(ChatHistoryController controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          for (int i = 0; i < controller.filters.length; i++) ...[
            InkWell(
              onTap: () => controller.selectFilter(i),
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: i == controller.selectedFilterIndex
                      ? AppColors.primary
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  controller.filters[i],
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: i == controller.selectedFilterIndex
                        ? AppColors.white
                        : AppColors.ink,
                  ),
                ),
              ),
            ),
            if (i < controller.filters.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }

  Widget _buildDeleteOlderButton(ChatHistoryController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
      child: InkWell(
        onTap: controller.confirmDeleteOlderChats,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFE3F4FA),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFCDE9F3)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.delete_outline, color: AppColors.error, size: 20),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Delete older chats',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.error,
                    ),
                  ),
                  Text(
                    'Manage your chat history',
                    style: TextStyle(fontSize: 11, color: AppColors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
