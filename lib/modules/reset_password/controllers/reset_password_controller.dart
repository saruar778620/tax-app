import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../models/reset_password_model.dart';
import '../widgets/password_changed_dialog.dart';

class ResetPasswordController extends GetxController {
  ResetPasswordModel state = const ResetPasswordModel();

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

  void saveChanges({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) {
    if (currentPassword.isEmpty ||
        newPassword.isEmpty ||
        confirmPassword.isEmpty) {
      Get.snackbar('Reset Password', 'Please fill in all password fields.');
      return;
    }
    if (newPassword.length < 6) {
      Get.snackbar(
        'Reset Password',
        'New password must be at least 6 characters.',
      );
      return;
    }
    if (newPassword != confirmPassword) {
      Get.snackbar('Reset Password', 'New passwords do not match.');
      return;
    }

    Get.dialog(
      PasswordChangedDialog(onGoToHomepage: goToHomepage),
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.42),
    );
  }

  void goToHomepage() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
    Get.offAllNamed(AppRoutes.home);
  }

  void goBack() => Get.back();
}
