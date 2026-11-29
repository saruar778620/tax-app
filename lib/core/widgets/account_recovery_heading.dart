import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class AccountRecoveryHeading extends StatelessWidget {
  const AccountRecoveryHeading({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  final String eyebrow;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: AppTextStyles.label.copyWith(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.cyan,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: AppTextStyles.title.copyWith(
            fontSize: 26,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: AppTextStyles.body.copyWith(
            fontSize: 13.5,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}
