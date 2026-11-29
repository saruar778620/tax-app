import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/circular_back_button.dart';

class HelpFaqsHeader extends StatelessWidget {
  const HelpFaqsHeader({
    super.key,
    this.title = 'Help & FAQs',
    this.onBackPressed,
  });

  final String title;
  final VoidCallback? onBackPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircularBackButton(
          onPressed: onBackPressed ?? () => Get.back(),
          size: 38,
        ),
        const SizedBox(width: 20),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
      ],
    );
  }
}
