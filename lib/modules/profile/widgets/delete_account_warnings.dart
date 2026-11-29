import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class DeleteAccountWarnings extends StatelessWidget {
  const DeleteAccountWarnings({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      'Your profile and login',
      'All AI chat history',
      'Saved and uploaded documents',
      'Fax history and saved articles',
    ];
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF5F5),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFFAD7D7)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: AppColors.error, size: 22),
                  SizedBox(width: 10),
                  Text(
                    "This can't be undone",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFFB33838)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Deleting your account permanently removes:',
                style: TextStyle(fontSize: 12.5, color: AppColors.grey),
              ),
              const SizedBox(height: 10),
              for (int i = 0; i < items.length; i++) ...[
                Row(
                  children: [
                    const Icon(Icons.cancel_outlined, size: 16, color: AppColors.error),
                    const SizedBox(width: 8),
                    Text(items[i], style: const TextStyle(fontSize: 12.5, color: AppColors.ink)),
                  ],
                ),
                if (i < items.length - 1) const SizedBox(height: 8),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF8E6),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFF6E3AE)),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.workspace_premium_outlined, size: 18, color: Color(0xFFD49A1A)),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Deleting your account does not cancel an App Store or Google Play subscription. Cancel it in your store settings first.',
                  style: TextStyle(fontSize: 11.5, height: 1.4, color: Color(0xFF7A5612)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
