import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/reset_password_model.dart';
import '../widgets/password_changed_dialog.dart';

class ResetPasswordController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  ResetPasswordModel state = const ResetPasswordModel();
  String? _resetToken;
  bool isLoading = false;

  bool get isRecoveryMode => _resetToken?.isNotEmpty ?? false;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map && args['resetToken'] is String) {
      _resetToken = args['resetToken'] as String;
    }
  }

  void toggleCurrentPasswordVisibility() {
    state = state.copyWith(
      isCurrentPasswordVisible: !state.isCurrentPasswordVisible,
    );
    update();
  }

  void toggleNewPasswordVisibility() {
    state = state.copyWith(
      isNewPasswordVisible: !state.isNewPasswordVisible,
    );
    update();
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(
      isConfirmPasswordVisible: !state.isConfirmPasswordVisible,
    );
    update();
  }

  Future<void> saveChanges({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    if (isLoading) return;
    if ((!isRecoveryMode && currentPassword.isEmpty) ||
        newPassword.isEmpty ||
        confirmPassword.isEmpty) {
      _showError('Please fill in all password fields.');
      return;
    }
    if (newPassword.length < 6) {
      _showError('New password must be at least 6 characters.');
      return;
    }
    if (newPassword != confirmPassword) {
      _showError('New passwords do not match.');
      return;
    }

    isLoading = true;
    update();
    try {
      final response = isRecoveryMode
          ? await _authService.resetPassword(
              resetToken: _resetToken!,
              password: newPassword,
            )
          : await _authService.changePassword(
              currentPassword: currentPassword,
              newPassword: newPassword,
            );
      if (!response.success) {
        _showError(response.message.isEmpty
            ? 'Unable to update your password.'
            : response.message);
        return;
      }
      Get.dialog(
        PasswordChangedDialog(
          buttonLabel: isRecoveryMode ? 'Go to Login' : 'Go to Homepage',
          onGoToHomepage: goToHomepage,
        ),
        barrierDismissible: false,
        barrierColor: Colors.black.withValues(alpha: 0.42),
      );
    } on ApiException catch (error) {
      _showError(error.message);
    } catch (_) {
      _showError('Unable to update your password. Please try again.');
    } finally {
      isLoading = false;
      update();
    }
  }

  void _showError(String message) {
    AppSnackbar.showError(title: 'Password', message: message);
  }

  void goToHomepage() {
    if (Get.isDialogOpen ?? false) Get.back();
    Get.offAllNamed(isRecoveryMode ? AppRoutes.login : AppRoutes.home);
  }

  void goBack() => Get.back();
}
