import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/app_validators.dart';
import '../../../routes/app_routes.dart';

class CreateAccountController extends GetxController {
  String countryCode = '+27';
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  void updateCountryCode(String value) {
    countryCode = value;
    update();
  }

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    update();
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
    update();
  }

  void createAccount({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
    required String confirmPassword,
  }) {
    final error = AppValidators.validateRequired(fullName, 'full name') ??
        AppValidators.validateEmail(email) ??
        AppValidators.validatePhone(phoneNumber) ??
        AppValidators.validatePassword(password) ??
        AppValidators.validateConfirmPassword(confirmPassword, password);
    if (error != null) {
      AppSnackbar.showError(title: 'Create account', message: error);
      return;
    }
    AppSnackbar.showSuccess(
      title: 'Create account',
      message: 'Account created! Please verify your email.',
    );
    Get.toNamed(AppRoutes.verifyEmail, arguments: email.trim());
  }

  void openLogin() => Get.offNamed(AppRoutes.login);
}
