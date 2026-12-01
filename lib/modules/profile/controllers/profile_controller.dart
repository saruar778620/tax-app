import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/services/auth_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/app_validators.dart';
import '../../../routes/app_routes.dart';
import '../models/profile_model.dart';
import '../services/profile_service.dart';

class ProfileController extends GetxController {
  final ProfileService _profileService = Get.find<ProfileService>();
  final AuthService _authService = Get.find<AuthService>();

  ProfileModel? profile;
  String countryCode = '+27';
  String? loadError;
  bool isLoading = false;
  bool isSaving = false;
  bool saveChatHistory = true;
  bool usageAnalytics = false;
  bool marketingEmails = true;

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    if (isLoading) return;
    isLoading = true;
    loadError = null;
    update();
    try {
      final response = await _profileService.getProfile();
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Unable to load your profile.'
              : response.message,
        );
      }
      profile = ProfileModel.fromResponse(response.data);
      if (profile!.phoneCode.isNotEmpty) countryCode = profile!.phoneCode;
      _authService.currentUser = {
        'fullName': profile!.fullName,
        'email': profile!.email,
        'phoneCode': profile!.phoneCode,
        'phone': profile!.phone,
      };
    } on ApiException catch (error) {
      loadError = error.message;
      AppSnackbar.showError(title: 'Profile', message: error.message);
    } catch (_) {
      loadError = 'Unable to load your profile. Please try again.';
      AppSnackbar.showError(title: 'Profile', message: loadError!);
    } finally {
      isLoading = false;
      update();
    }
  }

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

  Future<void> saveProfile({
    required String fullName,
    required String email,
    required String phoneNumber,
    XFile? avatar,
  }) async {
    if (isSaving || isLoading) return;
    final error = AppValidators.validateRequired(fullName, 'full name') ??
        AppValidators.validateEmail(email) ??
        AppValidators.validatePhone(phoneNumber);
    if (error != null) {
      AppSnackbar.showError(title: 'Edit Profile', message: error);
      return;
    }

    isSaving = true;
    update();
    try {
      final response = await _profileService.updateProfile(
        fullName: fullName.trim(),
        phoneCode: countryCode,
        phone: phoneNumber.trim(),
        avatar: avatar,
      );
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Unable to save your profile.'
              : response.message,
        );
      }
      final current = profile ?? ProfileModel(
        fullName: fullName,
        email: email,
        phoneCode: countryCode,
        phone: phoneNumber,
      );
      final serverProfile = ProfileModel.tryFromResponse(response.data);
      profile = current.copyWith(
        fullName: serverProfile?.fullName.isNotEmpty == true
            ? serverProfile!.fullName
            : fullName.trim(),
        email: serverProfile?.email.isNotEmpty == true
            ? serverProfile!.email
            : current.email,
        phoneCode: serverProfile?.phoneCode.isNotEmpty == true
            ? serverProfile!.phoneCode
            : countryCode,
        phone: serverProfile?.phone.isNotEmpty == true
            ? serverProfile!.phone
            : phoneNumber.trim(),
        avatarUrl: serverProfile?.avatarUrl.isNotEmpty == true
            ? serverProfile!.avatarUrl
            : avatar?.path ?? current.avatarUrl,
      );
      _authService.currentUser = {
        'fullName': profile!.fullName,
        'email': profile!.email,
        'phoneCode': profile!.phoneCode,
        'phone': profile!.phone,
        'avatarUrl': profile!.avatarUrl,
      };
      AppSnackbar.showSuccess(
        title: 'Edit Profile',
        message: response.message.isEmpty
            ? 'Profile changes saved.'
            : response.message,
      );
      Get.back();
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'Edit Profile', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'Edit Profile',
        message: 'Unable to save your profile. Please try again.',
      );
    } finally {
      isSaving = false;
      update();
    }
  }

  void triggerDataAction(String title, String message, {bool isError = false}) {
    if (isError) {
      AppSnackbar.showError(title: title, message: message);
    } else {
      AppSnackbar.showSuccess(title: title, message: message);
    }
  }

  void deleteAccount() => Get.toNamed(AppRoutes.deleteAccount);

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
