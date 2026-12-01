import 'package:flutter/material.dart';

import '../controllers/home_controller.dart';
import 'ask_question_section.dart';
import 'home_header.dart';
import 'home_request_state.dart';
import 'recent_activities_section.dart';
import 'tax_resources_section.dart';
import 'trial_banner_card.dart';

class HomeTabBody extends StatelessWidget {
  const HomeTabBody({super.key, required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    if (controller.homeData == null) {
      return HomeRequestState(
        isLoading: controller.isLoading,
        message: controller.loadError,
        onRetry: controller.fetchHome,
      );
    }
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
              greetingText: controller.greetingLabel,
            ),
            const SizedBox(height: 18),
            TrialBannerCard(
              timeRemaining: controller.trialRemaining,
              title: controller.planTitle,
              subtitle: controller.planSubtitle,
              usageSummary: controller.usageSummary,
            ),
            const SizedBox(height: 24),
            AskQuestionSection(
              textController: controller.questionController,
              suggestions: controller.suggestionChips,
              onSuggestionTap: controller.selectSuggestion,
              onSubmit: controller.submitQuestion,
            ),
            if (controller.recentActivities.isNotEmpty) ...[
              const SizedBox(height: 24),
              RecentActivitiesSection(activities: controller.recentActivities),
            ],
            if (controller.filteredResources.isNotEmpty) ...[
              const SizedBox(height: 24),
              TaxResourcesSection(
                categories: controller.resourceCategories,
                selectedCategoryIndex: controller.selectedCategoryIndex,
                onSelectCategory: controller.selectCategory,
                resources: controller.filteredResources,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
