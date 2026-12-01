import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/widgets/account_recovery_heading.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/circular_back_button.dart';
import '../../../core/widgets/primary_button.dart';
import '../controllers/reset_password_controller.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  late final ResetPasswordController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<ResetPasswordController>();
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    _controller.saveChanges(
      currentPassword: _currentPasswordController.text,
      newPassword: _newPasswordController.text,
      confirmPassword: _confirmPasswordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.loginBackground),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: GetBuilder<ResetPasswordController>(
                      builder: (controller) {
                        final model = controller.state;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 14),
                              CircularBackButton(onPressed: controller.goBack),
                              SizedBox(height: constraints.maxHeight * 0.04),
                              const AccountRecoveryHeading(
                                eyebrow: 'ACCOUNT RECOVERY',
                                title: 'Reset Password',
                                subtitle:
                                    'Enter your new password and make sure you remember it',
                              ),
                              const SizedBox(height: 26),
                              if (!controller.isRecoveryMode) ...[
                                AppTextField(
                                  label: 'Current Password',
                                  hint: '••••••••',
                                  controller: _currentPasswordController,
                                  obscureText: !model.isCurrentPasswordVisible,
                                  onVisibilityPressed:
                                      controller.toggleCurrentPasswordVisibility,
                                  textInputAction: TextInputAction.next,
                                ),
                                const SizedBox(height: 16),
                              ],
                              AppTextField(
                                label: 'New Password',
                                hint: '••••••••',
                                controller: _newPasswordController,
                                obscureText: !model.isNewPasswordVisible,
                                onVisibilityPressed:
                                    controller.toggleNewPasswordVisibility,
                                textInputAction: TextInputAction.next,
                              ),
                              const SizedBox(height: 16),
                              AppTextField(
                                label: 'Confirm Password',
                                hint: '••••••••',
                                controller: _confirmPasswordController,
                                obscureText: !model.isConfirmPasswordVisible,
                                onVisibilityPressed:
                                    controller.toggleConfirmPasswordVisibility,
                                textInputAction: TextInputAction.done,
                              ),
                              const SizedBox(height: 26),
                              PrimaryButton(
                                label: controller.isLoading
                                    ? 'Saving...'
                                    : controller.isRecoveryMode
                                        ? 'Reset Password'
                                        : 'Save Changes',
                                height: 52,
                                onPressed: controller.isLoading ? () {} : _submit,
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
