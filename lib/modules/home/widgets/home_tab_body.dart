import 'package:flutter/material.dart';

import '../controllers/home_controller.dart';
import 'ask_question_section.dart';
import 'home_header.dart';
import 'recent_activities_section.dart';
import 'tax_resources_section.dart';
import 'trial_banner_card.dart';

class HomeTabBody extends StatelessWidget {
  const HomeTabBody({super.key, required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(
              userName: controller.userName,
              notificationCount: controller.notificationCount,
            ),
            const SizedBox(height: 18),
            TrialBannerCard(
              timeRemaining: controller.trialRemaining,
            ),
            const SizedBox(height: 24),
            AskQuestionSection(
              textController: controller.questionController,
              suggestions: controller.suggestionChips,
              onSuggestionTap: controller.selectSuggestion,
              onSubmit: controller.submitQuestion,
            ),
            const SizedBox(height: 24),
            RecentActivitiesSection(
              activities: controller.recentActivities,
            ),
            const SizedBox(height: 24),
            TaxResourcesSection(
              categories: controller.resourceCategories,
              selectedCategoryIndex: controller.selectedCategoryIndex,
              onSelectCategory: controller.selectCategory,
              resources: controller.filteredResources,
            ),
          ],
        ),
      ),
    );
  }
}
