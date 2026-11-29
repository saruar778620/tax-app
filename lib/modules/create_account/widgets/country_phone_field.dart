import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class CountryPhoneField extends StatelessWidget {
  const CountryPhoneField({
    super.key,
    required this.countryCode,
    required this.phoneController,
    required this.onCountryChanged,
    this.validator,
  });

  final String countryCode;
  final TextEditingController phoneController;
  final ValueChanged<String> onCountryChanged;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PopupMenuButton<String>(
          onSelected: onCountryChanged,
          padding: EdgeInsets.zero,
          itemBuilder: (context) => const [
            PopupMenuItem(value: '+27', child: Text('+27')),
            PopupMenuItem(value: '+1', child: Text('+1')),
            PopupMenuItem(value: '+44', child: Text('+44')),
            PopupMenuItem(value: '+91', child: Text('+91')),
          ],
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 9),
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.border),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Text(countryCode, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down, size: 18, color: AppColors.grey),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextFormField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            validator: validator,
            style: const TextStyle(fontSize: 14, color: AppColors.primary),
            decoration: InputDecoration(
              isDense: true,
              hintText: '82 555 1234',
              hintStyle: AppTextStyles.body.copyWith(fontSize: 13),
              filled: true,
              fillColor: AppColors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              enabledBorder: _border(),
              focusedBorder: _border(AppColors.cyan),
              errorBorder: _border(AppColors.error),
              focusedErrorBorder: _border(AppColors.error),
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border([Color color = AppColors.border]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(22),
      borderSide: BorderSide(color: color),
    );
  }
}
