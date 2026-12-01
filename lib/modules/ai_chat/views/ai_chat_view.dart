import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../controllers/ai_chat_controller.dart';
import '../widgets/disclaimer_card.dart';

class AiChatView extends StatelessWidget {
  const AiChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AiChatController>(
      builder: (controller) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                  child: Column(
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 28),
                      _buildHeroSection(),
                      const SizedBox(height: 24),
                      const DisclaimerCard(),
                      const SizedBox(height: 20),
                      _buildCheckbox(controller),
                      const SizedBox(height: 20),
                      PrimaryButton(
                        label: controller.isSubmitting
                            ? 'Please wait...'
                            : 'Start Chatting',
                        onPressed: controller.startChatting,
                      ),
                      const SizedBox(height: 14),
                      _buildDisclaimerLink(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Row(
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
              boxShadow: [
                BoxShadow(
                  color: Color(0x120A2540),
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(Icons.arrow_back, size: 18, color: AppColors.ink),
          ),
        ),
        const SizedBox(width: 14),
        const Text(
          'AI Tax Assistant',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
      ],
    );
  }

  Widget _buildHeroSection() {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.paleCyan,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.smart_toy_outlined,
            color: AppColors.cyan,
            size: 32,
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Before you start',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'TaxRelief gpt. uses AI to give general tax\ninformation.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, height: 1.4, color: AppColors.grey),
        ),
      ],
    );
  }

  Widget _buildCheckbox(AiChatController controller) {
    return GestureDetector(
      onTap: controller.toggleAgreement,
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: controller.isAgreed ? AppColors.cyan : AppColors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: controller.isAgreed ? AppColors.cyan : AppColors.border,
                width: 1.5,
              ),
            ),
            child: controller.isAgreed
                ? const Icon(Icons.check, size: 16, color: AppColors.white)
                : null,
          ),
          const SizedBox(width: 10),
          const Text(
            'I understand and agree to the AI Disclaimer',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisclaimerLink() {
    return GestureDetector(
      onTap: () {},
      child: const Text(
        'Read full disclaimer',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.cyan,
          decoration: TextDecoration.underline,
          decorationColor: AppColors.cyan,
        ),
      ),
    );
  }
}
