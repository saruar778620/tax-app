import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../routes/app_routes.dart';
import '../models/home_models.dart';

class HomeController extends GetxController {
  final TextEditingController questionController = TextEditingController();

  final String userName = 'Shahzaib';
  final int notificationCount = 3;
  final String trialRemaining = '23h 45m left';

  int selectedCategoryIndex = 0;
  int currentNavIndex = 0;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments is Map && arguments['tabIndex'] is int) {
      currentNavIndex = arguments['tabIndex'] as int;
    }
  }

  final List<String> suggestionChips = const [
    'How can I reduce my income tax?',
    'Tax deduction?',
  ];

  final List<String> resourceCategories = const [
    'All',
    'Tax Basic',
    'Tax Planning',
    'Tax Deductions',
    'Tax Filing',
  ];

  final List<RecentActivityModel> recentActivities = const [
    RecentActivityModel(
      title: 'Income Tax Calculation',
      subtitle: "Here's how to calculate your income tax..",
      timeAgo: '26 minutes',
    ),
    RecentActivityModel(
      title: 'Income Tax Calculation',
      subtitle: "Here's how to calculate your income tax..",
      timeAgo: '26 minutes',
    ),
  ];

  final List<TaxResourceModel> allResources = const [
    TaxResourceModel(
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      tag: 'Tax Deductions',
      readTime: '7 min read',
      imageAsset: AppAssets.taxResource2,
    ),
    TaxResourceModel(
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      tag: 'Tax Deductions',
      readTime: '7 min read',
      imageAsset: AppAssets.taxResource2,
    ),
  ];

  List<TaxResourceModel> get filteredResources {
    if (selectedCategoryIndex == 0) {
      return allResources;
    }
    final selected = resourceCategories[selectedCategoryIndex].toLowerCase();
    final matches = allResources.where((item) {
      return item.category.toLowerCase().contains(selected) ||
          item.tag.toLowerCase().contains(selected);
    }).toList();
    return matches.isEmpty ? allResources : matches;
  }

  void selectCategory(int index) {
    if (selectedCategoryIndex == index) return;
    selectedCategoryIndex = index;
    update();
  }

  void selectSuggestion(String text) {
    questionController.text = text;
    update();
  }

  void submitQuestion() {
    final query = questionController.text.trim();
    if (query.isEmpty) {
      changeNavIndex(4);
      return;
    }
    questionController.clear();
    Get.toNamed(AppRoutes.aiChat, arguments: query);
  }

  void changeNavIndex(int index) {
    if (currentNavIndex == index) return;
    currentNavIndex = index;
    update();
  }

  @override
  void onClose() {
    questionController.dispose();
    super.onClose();
  }
}
