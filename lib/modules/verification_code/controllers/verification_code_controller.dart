import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../models/verification_code_model.dart';

class VerificationCodeController extends GetxController {
  static const String _defaultEmail = 'tan@gmail.com';

  VerificationCodeModel state = const VerificationCodeModel(email: _defaultEmail);

  @override
  void onInit() {
    super.onInit();
    state = state.copyWith(email: _resolveEmailArgument());
  }

  String _resolveEmailArgument() {
    final args = Get.arguments;
    if (args is String && args.trim().isNotEmpty) {
      return args.trim();
    }
    if (args is Map && args['email'] is String) {
      final email = (args['email'] as String).trim();
      if (email.isNotEmpty) return email;
    }
    return _defaultEmail;
  }

  void sendCode(String inputEmail) {
    final trimmed = inputEmail.trim();
    final updated = state.copyWith(email: trimmed);

    if (trimmed.isEmpty || !updated.isValidEmail) {
      Get.snackbar('Account Recovery', 'Please enter a valid email address.');
      return;
    }

    state = updated;
    update();
    Get.toNamed(
      AppRoutes.verifyEmail,
      arguments: {
        'email': trimmed,
        'nextRoute': AppRoutes.resetPassword,
      },
    );
  }

  void goBack() => Get.back();
}
