import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/chat_message_model.dart';

class ChatMessageActions extends StatelessWidget {
  const ChatMessageActions({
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
      children: [
        IconButton(
          onPressed: () => Clipboard.setData(
            ClipboardData(text: message.text),
          ),
          icon: const Icon(Icons.copy_outlined),
          tooltip: 'Copy response',
        ),
        IconButton(
          onPressed: () => onFeedback(
            message.feedback == 'like' ? null : 'like',
          ),
          icon: Icon(
            message.feedback == 'like'
                ? Icons.thumb_up
                : Icons.thumb_up_outlined,
          ),
          tooltip: 'Helpful',
        ),
        IconButton(
          onPressed: () => onFeedback(
            message.feedback == 'dislike' ? null : 'dislike',
          ),
          icon: Icon(
            message.feedback == 'dislike'
                ? Icons.thumb_down
                : Icons.thumb_down_outlined,
          ),
          tooltip: 'Not helpful',
        ),
        if (message.isFailed)
          TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh, size: 16),
            label: const Text('Retry'),
          ),
      ],
    );
  }
}
