import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/chat_message_model.dart';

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
  const AiChatBubble({super.key, required this.message});

  final ChatMessageModel message;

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
                if (message.bracketSummary != null) ...[
                  const SizedBox(height: 14),
                  _TaxBracketCard(summary: message.bracketSummary!),
                ],
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Icon(Icons.copy_outlined, size: 17, color: AppColors.grey),
                    SizedBox(width: 14),
                    Icon(Icons.thumb_up_outlined, size: 17, color: AppColors.grey),
                    SizedBox(width: 14),
                    Icon(Icons.thumb_down_outlined, size: 17, color: AppColors.grey),
                    SizedBox(width: 14),
                    Icon(Icons.volume_up_outlined, size: 17, color: AppColors.grey),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TaxBracketCard extends StatelessWidget {
  const _TaxBracketCard({required this.summary});

  final TaxBracketSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0E6C89), Color(0xFF158EB3)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF4CD995),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                summary.title,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _statBox(
                  'Total Gross',
                  summary.totalGross,
                  const Color(0x28083949),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _statBox(
                  'Taxable Income',
                  summary.taxableIncome,
                  const Color(0x33FFFFFF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                summary.deductionLabel,
                style: const TextStyle(fontSize: 11, color: Color(0xFFD6F1F8)),
              ),
              Text(
                summary.deductionAmount,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBox(String label, String value, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: Color(0xFFD6F1F8)),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
