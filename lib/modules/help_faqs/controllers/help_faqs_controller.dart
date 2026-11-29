import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../models/faq_item_model.dart';

class HelpFaqsController extends GetxController {
  final List<String> categories = const ['All', 'Subscription', 'IRS', 'Fax'];

  String selectedCategory = 'All';
  String searchQuery = '';
  final TextEditingController searchTextController = TextEditingController();

  final Set<int> expandedItemIds = {2};

  final List<FaqItemModel> allFaqs = const [
    FaqItemModel(
      id: 1,
      question: 'Is TaxRelief gpt. a replacement for a tax professional?',
      answer:
          'No. TaxRelief gpt. helps you prepare, discover deductions, and organize filings, but does not provide formal legal representation or CPA signed filings.',
      category: 'IRS',
    ),
    FaqItemModel(
      id: 2,
      question: 'How long is the free trial?',
      answer:
          'New accounts get one 24-hour free trial with premium features. After it ends you can subscribe monthly or yearly.',
      category: 'Subscription',
    ),
    FaqItemModel(
      id: 3,
      question: 'How do I cancel my subscription?',
      answer:
          'You can cancel anytime from your Profile under Subscription > Manage Plan, or directly in your Google Play Store / Apple ID subscriptions.',
      category: 'Subscription',
    ),
    FaqItemModel(
      id: 4,
      question: 'Can I pay the IRS inside the app?',
      answer:
          'We provide verified direct payment links and step-by-step guidance for IRS Direct Pay and EFTPS, ensuring safe transactions directly to the government.',
      category: 'IRS',
    ),
    FaqItemModel(
      id: 5,
      question: 'How do I know my fax was delivered?',
      answer:
          'Once submitted, you can track transmission in real-time under Fax History. A certified transmission receipt with timestamp is generated upon delivery.',
      category: 'Fax',
    ),
  ];

  List<FaqItemModel> get filteredFaqs {
    return allFaqs.where((faq) {
      final matchesCategory = selectedCategory == 'All' || faq.category == selectedCategory;
      final query = searchQuery.trim().toLowerCase();
      final matchesSearch = query.isEmpty ||
          faq.question.toLowerCase().contains(query) ||
          faq.answer.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void selectCategory(String category) {
    if (selectedCategory == category) return;
    selectedCategory = category;
    update();
  }

  void updateSearchQuery(String query) {
    searchQuery = query;
    update();
  }

  void clearSearch() {
    searchQuery = '';
    searchTextController.clear();
    update();
  }

  void toggleExpand(int id) {
    if (expandedItemIds.contains(id)) {
      expandedItemIds.remove(id);
    } else {
      expandedItemIds.add(id);
    }
    update();
  }

  bool isExpanded(int id) => expandedItemIds.contains(id);

  void contactSupport() {
    Get.toNamed(AppRoutes.contactSupport);
  }

  @override
  void onClose() {
    searchTextController.dispose();
    super.onClose();
  }
}
