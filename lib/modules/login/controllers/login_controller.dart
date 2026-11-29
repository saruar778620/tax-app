import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/app_validators.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  bool isPasswordVisible = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
    update();
  }

  void openForgotPassword() => Get.toNamed(AppRoutes.verificationCode);

  void openCreateAccount() => Get.toNamed(AppRoutes.createAccount);

  void submitLogin({required String email, required String password}) {
    final error = AppValidators.validateEmail(email) ??
        AppValidators.validatePassword(password);
    if (error != null) {
      AppSnackbar.showError(title: 'Login', message: error);
      return;
    }
    AppSnackbar.showSuccess(
      title: 'Login',
      message: 'Login successful.',
    );
    // Temporary bypass until login API is integrated.
    Get.offAllNamed(AppRoutes.home);
  }
}
