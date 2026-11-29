import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/app_validators.dart';
import '../../../routes/app_routes.dart';

class ProfileController extends GetxController {
  String countryCode = '+27';
  bool saveChatHistory = true;
  bool usageAnalytics = false;
  bool marketingEmails = true;

  void updateCountryCode(String value) {
    countryCode = value;
    update();
  }

  void toggleSaveChatHistory(bool value) {
    saveChatHistory = value;
    update();
  }

  void toggleUsageAnalytics(bool value) {
    usageAnalytics = value;
    update();
  }

  void toggleMarketingEmails(bool value) {
    marketingEmails = value;
    update();
  }

  void saveProfile({
    required String fullName,
    required String email,
    required String phoneNumber,
  }) {
    final error = AppValidators.validateRequired(fullName, 'full name') ??
        AppValidators.validateEmail(email) ??
        AppValidators.validatePhone(phoneNumber);
    if (error != null) {
      AppSnackbar.showError(title: 'Edit Profile', message: error);
      return;
    }
    AppSnackbar.showSuccess(
      title: 'Edit Profile',
      message: 'Profile changes saved.',
    );
    Get.back();
  }

  void triggerDataAction(String title, String message, {bool isError = false}) {
    if (isError) {
      AppSnackbar.showError(title: title, message: message);
    } else {
      AppSnackbar.showSuccess(title: title, message: message);
    }
  }

  void deleteAccount() {
    Get.toNamed(AppRoutes.deleteAccount);
  }

  void confirmDeleteAccount(String confirmationText) {
    if (confirmationText.trim() != 'DELETE') {
      AppSnackbar.showError(
        title: 'Delete Account',
        message: 'Please type DELETE to confirm.',
      );
      return;
    }
    Get.offAllNamed(AppRoutes.accountDeleted);
  }
}
