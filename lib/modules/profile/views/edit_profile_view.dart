import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/app_validators.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../core/widgets/primary_button.dart';
import '../../create_account/widgets/country_phone_field.dart';
import '../../create_account/widgets/create_account_input_field.dart';
import '../controllers/profile_controller.dart';
import '../widgets/edit_profile_header.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  XFile? _selectedAvatar;
  bool _isPickingAvatar = false;
  late final ProfileController _controller;
  bool _profileFieldsLoaded = false;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<ProfileController>();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickAvatar() async {
    if (_isPickingAvatar) return;
    setState(() => _isPickingAvatar = true);
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      if (image != null && mounted) {
        setState(() => _selectedAvatar = image);
      }
    } catch (_) {
      if (mounted) {
        AppSnackbar.showError(
          title: 'Profile photo',
          message: 'Unable to select a photo. Please try again.',
        );
      }
    } finally {
      if (mounted) setState(() => _isPickingAvatar = false);
    }
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      AppSnackbar.showError(
        title: 'Edit Profile',
        message: 'Please fix the errors in the form.',
      );
      return;
    }
    _controller.saveProfile(
      fullName: _nameController.text,
      email: _emailController.text,
      phoneNumber: _phoneController.text,
      avatar: _selectedAvatar,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      builder: (controller) {
        final profile = controller.profile;
        if (profile != null && !_profileFieldsLoaded) {
          _nameController.text = profile.fullName;
          _emailController.text = profile.email;
          _phoneController.text = profile.phone;
          _profileFieldsLoaded = true;
        }
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () => Get.back(),
                              borderRadius: BorderRadius.circular(999),
                              child: Container(
                                width: 38,
                                height: 38,
                                decoration: const BoxDecoration(
                                  color: AppColors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.arrow_back, size: 18, color: AppColors.ink),
                              ),
                            ),
                            const AppLogo(assetPath: AppAssets.splashLogo, width: 112),
                            const SizedBox(width: 38),
                          ],
                        ),
                        const SizedBox(height: 22),
                        EditProfileHeader(
                          fullName: profile?.fullName ?? 'Profile',
                          email: profile?.email ?? '',
                          avatarUrl: profile?.avatarUrl ?? '',
                          localAvatarPath: _selectedAvatar?.path,
                          onAvatarPressed: _pickAvatar,
                          isPickingAvatar: _isPickingAvatar,
                        ),
                        const SizedBox(height: 24),
                        CreateAccountInputField(
                          label: 'Full Name',
                          hint: 'Enter Your Full Name',
                          controller: _nameController,
                          validator: (v) => AppValidators.validateRequired(v ?? '', 'full name'),
                        ),
                        const SizedBox(height: 12),
                        CreateAccountInputField(
                          label: 'Email Address',
                          hint: 'Enter Your Email',
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (v) => AppValidators.validateEmail(v ?? ''),
                        ),
                        const SizedBox(height: 12),
                        const Text('Phone number', style: TextStyle(color: AppColors.grey, fontSize: 11)),
                        const SizedBox(height: 3),
                        CountryPhoneField(
                          countryCode: controller.countryCode,
                          phoneController: _phoneController,
                          onCountryChanged: controller.updateCountryCode,
                          validator: (v) => AppValidators.validatePhone(v ?? ''),
                        ),
                        const SizedBox(height: 24),
                        PrimaryButton(
                          label: controller.isLoading
                              ? 'Loading profile...'
                              : controller.isSaving
                                  ? 'Saving...'
                                  : profile == null
                                      ? 'Retry'
                                      : 'Save Changes',
                          height: 50,
                          onPressed: controller.isLoading || controller.isSaving
                              ? () {}
                              : profile == null
                                  ? () => controller.fetchProfile()
                                  : _save,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

}
