import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_validators.dart';
import 'country_phone_field.dart';
import 'create_account_input_field.dart';

class CreateAccountFields extends StatelessWidget {
  const CreateAccountFields({
    super.key,
    required this.fullNameController,
    required this.emailController,
    required this.phoneController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.countryCode,
    required this.onCountryChanged,
    required this.isPasswordVisible,
    required this.isConfirmPasswordVisible,
    required this.onPasswordVisibilityPressed,
    required this.onConfirmPasswordVisibilityPressed,
  });

  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final String countryCode;
  final ValueChanged<String> onCountryChanged;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final VoidCallback onPasswordVisibilityPressed;
  final VoidCallback onConfirmPasswordVisibilityPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CreateAccountInputField(
          label: 'Full Name',
          hint: 'Enter Your Full Name',
          controller: fullNameController,
          validator: (value) =>
              AppValidators.validateRequired(value ?? '', 'full name'),
        ),
        const SizedBox(height: 10),
        CreateAccountInputField(
          label: 'Email Address',
          hint: 'Enter Your Email',
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          validator: (value) => AppValidators.validateEmail(value ?? ''),
        ),
        const SizedBox(height: 10),
        const Text(
          'Phone number',
          style: TextStyle(color: AppColors.grey, fontSize: 11),
        ),
        const SizedBox(height: 3),
        CountryPhoneField(
          countryCode: countryCode,
          phoneController: phoneController,
          onCountryChanged: onCountryChanged,
          validator: (value) => AppValidators.validatePhone(value ?? ''),
        ),
        const SizedBox(height: 10),
        CreateAccountInputField(
          label: 'Password',
          hint: 'Enter Your Password',
          controller: passwordController,
          obscureText: !isPasswordVisible,
          onVisibilityPressed: onPasswordVisibilityPressed,
          validator: (value) => AppValidators.validatePassword(value ?? ''),
        ),
        const SizedBox(height: 10),
        CreateAccountInputField(
          label: 'Confirm Password',
          hint: 'Confirm Your Password',
          controller: confirmPasswordController,
          obscureText: !isConfirmPasswordVisible,
          onVisibilityPressed: onConfirmPasswordVisibilityPressed,
          validator: (value) => AppValidators.validateConfirmPassword(
            value ?? '',
            passwordController.text,
          ),
        ),
      ],
    );
  }
}
