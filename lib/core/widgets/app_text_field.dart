import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.obscureText = false,
    this.onVisibilityPressed,
    this.keyboardType,
    this.textInputAction,
    this.labelStyle,
    this.borderRadius = 33,
    this.height = 50,
  });

  final String label;
  final String hint;
  final TextEditingController? controller;
  final bool obscureText;
  final VoidCallback? onVisibilityPressed;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextStyle? labelStyle;
  final double borderRadius;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: labelStyle ?? AppTextStyles.label),
        const SizedBox(height: 6),
        SizedBox(
          height: height,
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            style: const TextStyle(fontSize: 14, color: AppColors.primary),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: AppTextStyles.body.copyWith(fontSize: 13.5),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              suffixIcon: onVisibilityPressed == null
                  ? null
                  : IconButton(
                      onPressed: onVisibilityPressed,
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        obscureText
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 18,
                        color: AppColors.lightGrey,
                      ),
                    ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: const BorderSide(color: AppColors.cyan),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
