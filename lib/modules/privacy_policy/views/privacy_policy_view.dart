import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/privacy_policy_controller.dart';
import '../widgets/privacy_policy_header.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PrivacyPolicyController>(
      init: Get.isRegistered<PrivacyPolicyController>()
          ? Get.find<PrivacyPolicyController>()
          : PrivacyPolicyController(),
      builder: (controller) => Scaffold(
        body: Stack(
          children: [
            Image.asset(
              AppAssets.legalPageBg,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const PrivacyPolicyHeader(),
                    const SizedBox(height: 28),
                    Text(
                      controller.section.title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...controller.paragraphs.map(
                      (paragraph) => Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: Text(
                          paragraph,
                          style: TextStyle(
                            fontSize: 14.5,
                            height: 1.6,
                            fontWeight: FontWeight.w400,
                            color: AppColors.ink.withValues(alpha: 0.78),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
