import 'dart:async';

import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../models/verify_email_model.dart';

class VerifyEmailController extends GetxController {
  static const int _initialResendSeconds = 34;
  static const String _defaultEmail = 'keira@example.com';

  VerifyEmailModel state = const VerifyEmailModel(email: _defaultEmail);
  String _nextRoute = AppRoutes.home;
  Timer? _resendTimer;

  @override
  void onInit() {
    super.onInit();
    state = state.copyWith(email: _resolveEmailArgument());
    _nextRoute = _resolveNextRoute();
    _startResendTimer();
  }

  String _resolveNextRoute() {
    final args = Get.arguments;
    if (args is Map && args['nextRoute'] is String) {
      return args['nextRoute'] as String;
    }
    return AppRoutes.home;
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

  void _startResendTimer() {
    _resendTimer?.cancel();
    state = state.copyWith(remainingSeconds: _initialResendSeconds);
    update();

    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.remainingSeconds <= 1) {
        timer.cancel();
        state = state.copyWith(remainingSeconds: 0);
      } else {
        state = state.copyWith(remainingSeconds: state.remainingSeconds - 1);
      }
      update();
    });
  }

  void updateOtpCode(String code) {
    state = state.copyWith(otpCode: code);
    update();
  }

  void resendCode() {
    if (!state.canResend) return;
    _startResendTimer();
    Get.snackbar(
      'Code Sent',
      'A new verification code was sent to ${state.email}.',
    );
  }

  void verifyEmail() {
    if (!state.isCodeComplete) {
      Get.snackbar(
        'Verify Email',
        'Please enter the complete 6-digit verification code.',
      );
      return;
    }
    if (_nextRoute == AppRoutes.resetPassword) {
      Get.offNamed(AppRoutes.resetPassword);
    } else {
      Get.offAllNamed(_nextRoute);
    }
  }

  void changeEmail() {
    Get.back();
  }

  @override
  void onClose() {
    _resendTimer?.cancel();
    super.onClose();
  }
}
