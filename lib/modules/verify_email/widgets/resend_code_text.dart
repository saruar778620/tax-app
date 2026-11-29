import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class ResendCodeText extends StatelessWidget {
  const ResendCodeText({
    super.key,
    required this.canResend,
    required this.formattedTime,
    required this.onResendPressed,
  });

  final bool canResend;
  final String formattedTime;
  final VoidCallback onResendPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't get it? ",
          style: AppTextStyles.body.copyWith(fontSize: 13),
        ),
        if (canResend)
          GestureDetector(
            onTap: onResendPressed,
            child: Text(
              'Resend code',
              style: AppTextStyles.label.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.cyan,
              ),
            ),
          )
        else
          Text(
            'Resend in $formattedTime',
            style: AppTextStyles.label.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
      ],
    );
  }
}
