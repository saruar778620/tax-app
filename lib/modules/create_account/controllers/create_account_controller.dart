import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/app_validators.dart';
import '../../../routes/app_routes.dart';

class CreateAccountController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  String countryCode = '+27';
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  bool isLoading = false;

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

  Future<void> createAccount({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    if (isLoading) return;
    final error = AppValidators.validateRequired(fullName, 'full name') ??
        AppValidators.validateEmail(email) ??
        AppValidators.validatePhone(phone) ??
        AppValidators.validatePassword(password) ??
        AppValidators.validateConfirmPassword(confirmPassword, password);
    if (error != null) {
      AppSnackbar.showError(title: 'Create account', message: error);
      return;
    }

    isLoading = true;
    update();
    try {
      final response = await _authService.register(
        fullName: fullName.trim(),
        email: email.trim(),
        phoneCode: countryCode,
        phone: phone.trim(),
        password: password,
      );
      if (!response.success) {
        AppSnackbar.showError(
          title: 'Create account',
          message: response.message.isEmpty
              ? 'Unable to create your account.'
              : response.message,
        );
        return;
      }
      AppSnackbar.showSuccess(
        title: 'Create account',
        message: response.message.isEmpty
            ? 'Account created. Please verify your email.'
            : response.message,
      );
      Get.toNamed(AppRoutes.verifyEmail, arguments: email.trim());
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Create account', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'Create account',
        message: 'Unable to create your account. Please try again.',
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  void openLogin() => Get.offNamed(AppRoutes.login);
}
