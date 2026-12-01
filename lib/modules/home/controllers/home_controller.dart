import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../routes/app_routes.dart';
import '../models/home_models.dart';
import '../services/home_service.dart';

class HomeController extends GetxController {
  final HomeService _homeService = Get.find<HomeService>();
  final TextEditingController questionController = TextEditingController();

  HomeData? homeData;
  bool isLoading = false;
  String? loadError;
  int selectedCategoryIndex = 0;
  int currentNavIndex = 0;

  String get userName => homeData?.userName ?? 'there';
  String get greetingLabel =>
      homeData?.greetingLabel ?? 'Welcome back 🙌';
  int get notificationCount => homeData?.notificationCount ?? 0;
  String get trialRemaining => homeData?.trialRemaining ?? '';
  String get planTitle => homeData?.planTitle ?? 'Free Trial Active';
  String get planSubtitle => homeData?.planSubtitle ?? 'Enjoy Premium features';
  String get usageSummary => homeData?.usageSummary ?? '';
  List<String> get suggestionChips => homeData?.suggestions ?? const [];
  List<RecentActivityModel> get recentActivities =>
      homeData?.recentActivities ?? const [];
  List<String> get resourceCategories =>
      homeData?.resourceCategories ?? const ['All'];

  List<TaxResourceModel> get filteredResources {
    final resources = homeData?.resources ?? const <TaxResourceModel>[];
    if (selectedCategoryIndex <= 0 ||
        selectedCategoryIndex >= resourceCategories.length) {
      return resources;
    }
    final selected = resourceCategories[selectedCategoryIndex].toLowerCase();
    return resources.where((item) {
      return item.category.toLowerCase() == selected ||
          item.tag.toLowerCase() == selected;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments is Map && arguments['tabIndex'] is int) {
      currentNavIndex = arguments['tabIndex'] as int;
    }
    fetchHome();
  }

  Future<void> fetchHome() async {
    if (isLoading) return;
    isLoading = true;
    loadError = null;
    update();
    try {
      final response = await _homeService.fetchHome();
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Unable to load the home screen.'
              : response.message,
        );
      }
      if (response.data is! Map<String, dynamic>) {
        throw const FormatException('Home response is not an object.');
      }
      homeData = HomeData.fromJson(response.data as Map<String, dynamic>);
    } on ApiException catch (error) {
      loadError = error.statusCode == null
          ? error.message
          : '${error.message} (HTTP ${error.statusCode})';
    } catch (_) {
      loadError = 'Unable to load the home screen. Please try again.';
    } finally {
      isLoading = false;
      update();
    }
  }

  void selectCategory(int index) {
    if (index < 0 || index >= resourceCategories.length) return;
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
