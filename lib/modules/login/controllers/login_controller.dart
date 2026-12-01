import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/app_validators.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  bool isPasswordVisible = false;
  bool isLoading = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    update();
  }

  void openForgotPassword() => Get.toNamed(AppRoutes.verificationCode);

  void openCreateAccount() => Get.toNamed(AppRoutes.createAccount);

  Future<void> submitLogin({
    required String email,
    required String password,
  }) async {
    if (isLoading) return;
    final error = AppValidators.validateEmail(email) ??
        AppValidators.validatePassword(password);
    if (error != null) {
      AppSnackbar.showError(title: 'Login', message: error);
      return;
    }

    isLoading = true;
    update();
    try {
      final response = await _authService.login(
        email: email.trim(),
        password: password,
      );
      if (!response.success) {
        AppSnackbar.showError(
          title: 'Login',
          message: response.message.isNotEmpty
              ? response.message
              : 'Unable to log in. Please try again.',
        );
        return;
      }
      AppSnackbar.showSuccess(title: 'Login', message: 'Login successful.');
      Get.offAllNamed(AppRoutes.home);
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Login', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'Login',
        message: 'Unable to log in. Please try again.',
      );
    } finally {
      isLoading = false;
      update();
    }
  }
}
