import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/circular_back_button.dart';
import '../../../core/widgets/primary_button.dart';
import '../controllers/verification_code_controller.dart';
import '../widgets/account_recovery_heading.dart';

class VerificationCodeView extends StatefulWidget {
  const VerificationCodeView({super.key});

  @override
  State<VerificationCodeView> createState() => _VerificationCodeViewState();
}

class _VerificationCodeViewState extends State<VerificationCodeView> {
  final _emailController = TextEditingController();
  late final VerificationCodeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<VerificationCodeController>();
    if (Get.arguments != null) {
      _emailController.text = _controller.state.email;
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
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
                    child: GetBuilder<VerificationCodeController>(
                      builder: (controller) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 14),
                              CircularBackButton(onPressed: controller.goBack),
                              SizedBox(height: constraints.maxHeight * 0.045),
                              AccountRecoveryHeading(
                                eyebrow: 'ACCOUNT RECOVERY',
                                title: 'Reset your password',
                                subtitle:
                                    'Enter your email to receive a password recovery code.',
                              ),
                              const SizedBox(height: 28),
                              AppTextField(
                                label: 'EMAIL ADDRESS',
                                hint: 'tanzidaqwa@gmail.com',
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.done,
                                labelStyle: AppTextStyles.label.copyWith(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.grey,
                                  letterSpacing: 0.7,
                                ),
                              ),
                              const SizedBox(height: 24),
                              PrimaryButton(
                                label: controller.state.isSending
                                    ? 'Sending...'
                                    : 'Send Code',
                                height: 52,
                                onPressed: controller.state.isSending
                                    ? () {}
                                    : () => controller.sendCode(_emailController.text),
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
