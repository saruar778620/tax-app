import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../help_content/services/help_content_service.dart';
import '../models/faq_item_model.dart';

class HelpFaqsController extends GetxController {
  HelpFaqsController({this._service});

  final HelpContentService? _service;
  HelpContentService get service => _service ?? Get.find<HelpContentService>();

  String selectedCategory = 'All';
  String searchQuery = '';
  bool isLoading = false;
  final TextEditingController searchTextController = TextEditingController();
  final Set<String> expandedItemIds = {};
  List<_FaqCategory> _categories = [];
  List<FaqItemModel> allFaqs = [];

  List<String> get categories => [
        'All',
        ..._categories.map((category) => category.name),
      ];

  List<FaqItemModel> get filteredFaqs => allFaqs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchFaqs();
  }

  Future<void> fetchCategories() async {
    try {
      final response = await service.getFaqCategories();
      _categories = _readList(response.data)
          .whereType<Map>()
          .map((item) => _FaqCategory.fromJson(Map<String, dynamic>.from(item)))
          .where((category) => category.id.isNotEmpty)
          .toList();
    } catch (_) {
      _categories = [];
    } finally {
      update();
    }
  }

  Future<void> fetchFaqs() async {
    isLoading = true;
    update();
    try {
      final response = await service.getFaqs(
        categoryId: _selectedCategoryId,
        search: searchQuery,
      );
      allFaqs = _readList(response.data)
          .whereType<Map>()
          .map((item) => FaqItemModel.fromJson(Map<String, dynamic>.from(item)))
          .where((faq) => faq.id.isNotEmpty)
          .toList();
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> selectCategory(String category) async {
    if (selectedCategory == category) return;
    selectedCategory = category;
    await fetchFaqs();
  }

  Future<void> updateSearchQuery(String query) async {
    searchQuery = query;
    await fetchFaqs();
  }

  void clearSearch() {
    searchQuery = '';
    searchTextController.clear();
    fetchFaqs();
  }

  void toggleExpand(String id) {
    expandedItemIds.contains(id)
        ? expandedItemIds.remove(id)
        : expandedItemIds.add(id);
    update();
  }

  bool isExpanded(String id) => expandedItemIds.contains(id);

  void contactSupport() => Get.toNamed(AppRoutes.contactSupport);

  String? get _selectedCategoryId {
    if (selectedCategory == 'All') return null;
    return _categories
        .where((category) => category.name == selectedCategory)
        .map((category) => category.id)
        .firstOrNull;
  }

  List<dynamic> _readList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      final items = data['items'] ?? data['faqs'] ?? data['categories'];
      if (items is List) return items;
    }
    return [];
  }

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }
}

class _FaqCategory {
  const _FaqCategory({required this.id, required this.name});

  final String id;
  final String name;

  factory _FaqCategory.fromJson(Map<String, dynamic> json) => _FaqCategory(
        id: (json['id'] ?? json['_id'] ?? '').toString(),
        name: (json['name'] ?? json['title'] ?? 'Category').toString(),
      );
}
