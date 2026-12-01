import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/widgets/primary_button.dart';
import '../controllers/verify_email_controller.dart';
import '../widgets/otp_code_input_row.dart';
import '../widgets/resend_code_text.dart';
import '../widgets/verify_email_header.dart';
import '../widgets/verify_email_inbox_badge.dart';

class VerifyEmailView extends StatelessWidget {
  const VerifyEmailView({super.key});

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
                    child: GetBuilder<VerifyEmailController>(
                      builder: (controller) {
                        final model = controller.state;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              const SizedBox(height: 12),
                              VerifyEmailHeader(
                                title: 'Verify your email',
                                onBackPressed: controller.changeEmail,
                              ),
                              SizedBox(height: constraints.maxHeight * 0.06),
                              VerifyEmailInboxBadge(email: model.email),
                              const SizedBox(height: 28),
                              OtpCodeInputRow(
                                onCodeChanged: controller.updateOtpCode,
                              ),
                              const SizedBox(height: 20),
                              ResendCodeText(
                                canResend: model.canResend && !model.isResending,
                                formattedTime: model.formattedTimer,
                                onResendPressed: controller.resendCode,
                              ),
                              const SizedBox(height: 36),
                              PrimaryButton(
                                label: controller.state.isVerifying
                                    ? 'Verifying...'
                                    : 'Verify Email',
                                height: 52,
                                onPressed: controller.state.isVerifying
                                    ? () {}
                                    : controller.verifyEmail,
                              ),
                              const SizedBox(height: 20),
                              _changeEmailButton(controller),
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

  Widget _changeEmailButton(VerifyEmailController controller) {
    return GestureDetector(
      onTap: controller.changeEmail,
      child: Text(
        'Wrong email? Change it',
        style: AppTextStyles.label.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.cyan,
        ),
      ),
    );
  }
}
