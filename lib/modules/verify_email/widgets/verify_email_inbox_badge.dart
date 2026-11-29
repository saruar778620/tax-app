import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class VerifyEmailInboxBadge extends StatelessWidget {
  const VerifyEmailInboxBadge({
    super.key,
    required this.email,
  });

  final String email;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.paleCyan.withValues(alpha: 0.85),
          ),
          child: const Icon(
            Icons.mail_outline_rounded,
            size: 30,
            color: AppColors.cyan,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Check your inbox',
          textAlign: TextAlign.center,
          style: AppTextStyles.title.copyWith(
            fontSize: 22,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'We sent a 6-digit code to $email.\nEnter it below to activate your account.',
          textAlign: TextAlign.center,
          style: AppTextStyles.body.copyWith(
            fontSize: 13.5,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}
