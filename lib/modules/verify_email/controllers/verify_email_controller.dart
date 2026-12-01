import 'dart:async';

import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/verify_email_model.dart';

class VerifyEmailController extends GetxController {
  static const int _initialResendSeconds = 34;
  static const String _defaultEmail = 'keira@example.com';

  final AuthService _authService = Get.find<AuthService>();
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
    if (args is String && args.trim().isNotEmpty) return args.trim();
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

  Future<void> resendCode() async {
    if (!state.canResend || state.isResending) return;
    state = state.copyWith(isResending: true);
    update();
    try {
      final response = await _authService.resendOtp(
        email: state.email,
        purpose: _isPasswordRecovery ? 'reset' : 'verify',
      );
      if (!response.success) {
        _showError(response.message, 'Could not resend the code.');
        return;
      }
      _startResendTimer();
      AppSnackbar.showSuccess(
        title: 'Code Sent',
        message: response.message.isEmpty
            ? 'A new code was sent to ${state.email}.'
            : response.message,
      );
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Verify Email', message: error.message);
    } catch (_) {
      _showError('', 'Could not resend the code. Please try again.');
    } finally {
      state = state.copyWith(isResending: false);
      update();
    }
  }

  Future<void> verifyEmail() async {
    if (!state.isCodeComplete || state.isVerifying) {
      if (!state.isCodeComplete) {
        _showError('', 'Please enter the complete 6-digit verification code.');
      }
      return;
    }
    state = state.copyWith(isVerifying: true);
    update();
    try {
      final response = _isPasswordRecovery
          ? await _authService.verifyResetOtp(
              email: state.email,
              otp: state.otpCode,
            )
          : await _authService.verifyEmail(
              email: state.email,
              otp: state.otpCode,
            );
      if (!response.success) {
        _showError(response.message, 'The code could not be verified.');
        return;
      }
      if (_isPasswordRecovery) {
        final data = response.data;
        final resetToken = data is Map<String, dynamic>
            ? data['resetToken'] as String?
            : null;
        if (resetToken == null || resetToken.isEmpty) {
          _showError('', 'The server did not return a password reset token.');
          return;
        }
        Get.offNamed(
          AppRoutes.resetPassword,
          arguments: {'resetToken': resetToken, 'email': state.email},
        );
      } else {
        AppSnackbar.showSuccess(title: 'Verify Email', message: 'Email verified.');
        Get.offAllNamed(AppRoutes.home);
      }
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Verify Email', message: error.message);
    } catch (_) {
      _showError('', 'Could not verify the code. Please try again.');
    } finally {
      state = state.copyWith(isVerifying: false);
      update();
    }
  }

  bool get _isPasswordRecovery => _nextRoute == AppRoutes.resetPassword;

  void _showError(String message, String fallback) {
    AppSnackbar.showError(
      title: 'Verify Email',
      message: message.isEmpty ? fallback : message,
    );
  }

  void changeEmail() => Get.back();

  @override
  void onClose() {
    _resendTimer?.cancel();
    super.onClose();
  }
}
