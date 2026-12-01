import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_logo.dart';
import '../controllers/ai_chat_conversation_controller.dart';
import '../widgets/chat_input_card.dart';
import '../widgets/chat_message_bubbles.dart';
import '../widgets/conversation_status_view.dart';

class AiChatConversationView extends StatelessWidget {
  const AiChatConversationView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AiChatConversationController>(
      builder: (controller) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: Column(
                  children: [
                    _buildHeader(controller),
                    Expanded(
                      child: controller.isLoadingConversation
                          ? const Center(child: CircularProgressIndicator())
                          : controller.loadError != null
                              ? ConversationStatusView(
                                  message: controller.loadError!,
                                  onRetry: controller.fetchConversation,
                                )
                              : controller.messages.isEmpty
                                  ? _buildEmptyState(controller)
                                  : _buildMessageList(controller),
                    ),
                    if (controller.messages.isEmpty)
                      _buildSuggestionChips(controller),
                    ChatInputCard(
                      controller: controller.messageController,
                      onSend: controller.sendMessage,
                      onCreditsTap: controller.showOutOfCreditsDialog,
                      isSending: controller.isSending,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(AiChatConversationController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 8),
      child: Row(
        children: [
          _circleButton(icon: Icons.arrow_back, onTap: () => Get.back()),
          const SizedBox(width: 14),
          const AppLogo(assetPath: AppAssets.splashLogo, width: 112),
          const Spacer(),
          _circleButton(
            icon: Icons.view_sidebar_outlined,
            onTap: controller.openHistory,
          ),
          const SizedBox(width: 8),
          _circleButton(
            icon: Icons.add_circle_outline,
            onTap: controller.startFreshChat,
          ),
        ],
      ),
    );
  }

  Widget _circleButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 38,
        height: 38,
        decoration: const BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Color(0x140A2540),
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Icon(icon, size: 18, color: AppColors.ink),
      ),
    );
  }

  Widget _buildEmptyState(AiChatConversationController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 36),
          Text(
            'Hi, ${controller.userName}! ✨',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'How can I assist you?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your smart financial assistant is ready',
            style: TextStyle(fontSize: 12.5, color: AppColors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageList(AiChatConversationController controller) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      itemCount: controller.messages.length,
      itemBuilder: (_, index) {
        final message = controller.messages[index];
        if (message.isUser) return UserChatBubble(message: message);
        return AiChatBubble(
          message: message,
          onFeedback: (value) => controller.sendFeedback(message, value),
          onRetry: () => controller.retryMessage(message),
        );
      },
    );
  }

  Widget _buildSuggestionChips(AiChatConversationController controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (int i = 0; i < controller.suggestions.length; i++) ...[
            InkWell(
              onTap: () => controller.selectSuggestion(controller.suggestions[i]),
              borderRadius: BorderRadius.circular(999),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x100A2540),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      i == 0 ? Icons.search : Icons.auto_awesome,
                      size: 15,
                      color: i == 0 ? AppColors.grey : AppColors.gold,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      controller.suggestions[i],
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (i < controller.suggestions.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
