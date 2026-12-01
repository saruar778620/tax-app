import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/verification_code_model.dart';

class VerificationCodeController extends GetxController {
  static const String _defaultEmail = 'tan@gmail.com';

  final AuthService _authService = Get.find<AuthService>();
  VerificationCodeModel state = const VerificationCodeModel(email: _defaultEmail);

  @override
  void onInit() {
    super.onInit();
    state = state.copyWith(email: _resolveEmailArgument());
  }

  String _resolveEmailArgument() {
    final args = Get.arguments;
    if (args is String && args.trim().isNotEmpty) return args.trim();
    if (args is Map && args['email'] is String) {
      final email = (args['email'] as String).trim();
      if (email.isNotEmpty) return email;
    }
    return _defaultEmail;
  }

  Future<void> sendCode(String inputEmail) async {
    if (state.isSending) return;
    final email = inputEmail.trim();
    if (!state.copyWith(email: email).isValidEmail) {
      AppSnackbar.showError(
        title: 'Account Recovery',
        message: 'Please enter a valid email address.',
      );
      return;
    }

    state = state.copyWith(email: email, isSending: true);
    update();
    try {
      final response = await _authService.forgotPassword(email: email);
      if (!response.success) {
        _showError(response.message);
        return;
      }
      state = state.copyWith(isSending: false);
      update();
      Get.toNamed(
        AppRoutes.verifyEmail,
        arguments: {'email': email, 'nextRoute': AppRoutes.resetPassword},
      );
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Account Recovery', message: error.message);
    } catch (_) {
      _showError('Unable to send a recovery code. Please try again.');
    } finally {
      state = state.copyWith(isSending: false);
      update();
    }
  }

  void _showError(String message) {
    AppSnackbar.showError(
      title: 'Account Recovery',
      message: message.isEmpty
          ? 'Unable to send a recovery code. Please try again.'
          : message,
    );
  }

  void goBack() => Get.back();
}
