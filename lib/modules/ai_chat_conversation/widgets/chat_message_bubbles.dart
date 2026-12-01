import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/chat_message_model.dart';
import 'chat_message_actions.dart';

class UserChatBubble extends StatelessWidget {
  const UserChatBubble({super.key, required this.message});

  final ChatMessageModel message;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          constraints: const BoxConstraints(maxWidth: 270),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF20A6CA), Color(0xFF137C9E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            message.text,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.4,
              color: AppColors.white,
            ),
          ),
        ),
        const SizedBox(height: 5),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message.time,
              style: const TextStyle(fontSize: 11, color: AppColors.grey),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.done_all, size: 14, color: AppColors.cyan),
          ],
        ),
      ],
    );
  }
}

class AiChatBubble extends StatelessWidget {
  const AiChatBubble({
    super.key,
    required this.message,
    required this.onFeedback,
    required this.onRetry,
  });

  final ChatMessageModel message;
  final ValueChanged<String?> onFeedback;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          margin: const EdgeInsets.only(top: 6),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [Color(0xFFE7DFFF), Color(0xFF7B61FF)],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x100A2540),
                  blurRadius: 14,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.text,
                  style: const TextStyle(
                    fontSize: 13.5,
                    height: 1.45,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  message.time,
                  style: const TextStyle(fontSize: 11, color: AppColors.grey),
                ),
                ChatMessageActions(
                  message: message,
                  onFeedback: onFeedback,
                  onRetry: onRetry,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
