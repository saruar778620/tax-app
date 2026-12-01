import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../home/widgets/recent_activities_section.dart';
import '../controllers/new_chat_controller.dart';
import 'feature_grid.dart';

class NewChatBody extends StatelessWidget {
  const NewChatBody({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NewChatController>(
      init: NewChatController(),
      builder: (controller) {
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
            child: Column(
              children: [
                _buildHeader(controller),
                const SizedBox(height: 24),
                _buildHeroSection(),
                const SizedBox(height: 20),
                PrimaryButton(
                  label: 'New Chat',
                  onPressed: controller.startNewChat,
                ),
                const SizedBox(height: 24),
                RecentActivitiesSection(
                  activities: controller.recentActivities,
                  isLoading: controller.isLoadingRecentChats,
                ),
                const SizedBox(height: 20),
                const FeatureGrid(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(NewChatController controller) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Spacer(),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'TaxRelief ',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  fontStyle: FontStyle.italic,
                  color: AppColors.ink,
                ),
              ),
              TextSpan(
                text: 'gpt.',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
        Spacer(),
      ],
    );
  }

  Widget _buildHeroSection() {
    return const Column(
      children: [
        Text(
          'Tell Us Your Tax Problem?',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Describe your tax concerns, and our\n'
          'AI assistant will help you find the right guidance.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, height: 1.5, color: AppColors.grey),
        ),
      ],
    );
  }
}
