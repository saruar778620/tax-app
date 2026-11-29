import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/app_validators.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../core/widgets/primary_button.dart';
import '../../create_account/widgets/country_phone_field.dart';
import '../../create_account/widgets/create_account_input_field.dart';
import '../controllers/profile_controller.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'Thabo Nkosi');
  final _emailController = TextEditingController(text: 'thabo.nkosi@email.com');
  final _phoneController = TextEditingController(text: '82 555 1234');
  late final ProfileController _controller;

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
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      builder: (controller) {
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
                        Center(child: _buildAvatar()),
                        const SizedBox(height: 12),
                        const Center(
                          child: Text('Thabo Nkosi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.ink)),
                        ),
                        const SizedBox(height: 2),
                        const Center(
                          child: Text('thabo.nkosi@email.com', style: TextStyle(fontSize: 12.5, color: AppColors.grey)),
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
                        PrimaryButton(label: 'Save Changes', height: 50, onPressed: _save),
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

  Widget _buildAvatar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipOval(
          child: Image.asset(AppAssets.avatar, width: 76, height: 76, fit: BoxFit.cover),
        ),
        Positioned(
          right: -2,
          bottom: -2,
          child: Container(
            width: 26,
            height: 26,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Color(0x180A2540), blurRadius: 6)],
            ),
            child: const Icon(Icons.camera_alt_outlined, size: 14, color: AppColors.cyan),
          ),
        ),
      ],
    );
  }
}
