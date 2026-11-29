import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';

class AppSnackbar {
  AppSnackbar._();

  static void showSuccess({
    required String title,
    required String message,
  }) {
    _show(
      title: title,
      message: message,
      backgroundColor: AppColors.success,
    );
  }

  static void showError({
    required String title,
    required String message,
  }) {
    _show(
      title: title,
      message: message,
      backgroundColor: AppColors.error,
    );
  }

  static void _show({
    required String title,
    required String message,
    required Color backgroundColor,
  }) {
    if (Get.isSnackbarOpen) {
      Get.closeCurrentSnackbar();
    }
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: backgroundColor,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }
}
