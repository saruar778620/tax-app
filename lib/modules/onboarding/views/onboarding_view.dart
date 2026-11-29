import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_logo.dart';
import '../../../core/widgets/primary_button.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_photo_collage.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.createAccountBackground),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20),
                          const AppLogo(
                            assetPath: AppAssets.splashLogo,
                            width: 155,
                          ),
                          SizedBox(height: constraints.maxHeight * 0.06),
                          const OnboardingPhotoCollage(),
                          const SizedBox(height: 26),
                          _headline(),
                          const SizedBox(height: 12),
                          const Text(
                            'TaxRelief AI guides your filing, discovers hidden\ndeductions, and keeps every document\norganized and stress-free.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF526078),
                              fontSize: 13.5,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 26),
                          PrimaryButton(
                            label: 'Get Started',
                            height: 52,
                            onPressed: controller.getStarted,
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: controller.openLogin,
                            child: const Text(
                              'I already have an account',
                              style: TextStyle(
                                color: Color(0xFF7B8BA3),
                                fontSize: 12,
                              ),
                            ),
                          ),
                          SizedBox(height: constraints.maxHeight * 0.05),
                        ],
                      ),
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

  Widget _headline() => const Column(
        children: [
          Text(
            'Take a breath.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.primary,
              fontFamily: 'Georgia',
              fontSize: 30,
              fontWeight: FontWeight.bold,
              height: 1.1,
            ),
          ),
          Text(
            "You're in a safe space.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.primary,
              fontFamily: 'Georgia',
              fontSize: 28,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.bold,
              height: 1.15,
            ),
          ),
        ],
      );
}
