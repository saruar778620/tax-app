import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/circular_back_button.dart';

class PrivacyPolicyHeader extends StatelessWidget {
  const PrivacyPolicyHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircularBackButton(
          onPressed: () => Get.back(),
          size: 40,
          iconSize: 18,
        ),
        const SizedBox(width: 16),
        const Text(
          'Privacy Policy',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
      ],
    );
  }
}
