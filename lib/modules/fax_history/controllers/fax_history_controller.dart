import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/fax_history_item_model.dart';

class FaxHistoryController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  bool isSearching = false;
  String selectedFilter = 'All';

  final List<FaxHistoryItemModel> allItems = const [
    FaxHistoryItemModel(
      id: '1',
      fileName: 'Form 1040.pdf',
      recipient: 'To: IRS Processing Center',
      dateTime: 'Apr 15, 2026 · 10:24 AM',
      status: FaxStatus.delivered,
    ),
    FaxHistoryItemModel(
      id: '2',
      fileName: 'W-9_Form.pdf',
      recipient: 'To: IRS',
      dateTime: 'Apr 12, 2026 · 11:20 AM',
      status: FaxStatus.sending,
    ),
    FaxHistoryItemModel(
      id: '3',
      fileName: 'Schedule A.pdf',
      recipient: 'To: IRS Tax Office',
      dateTime: 'Apr 10, 2026 · 4:15 PM',
      status: FaxStatus.failed,
    ),
    FaxHistoryItemModel(
      id: '4',
      fileName: 'Tax_Return_2024.pdf',
      recipient: 'To: IRS',
      dateTime: 'Apr 08, 2026 · 2:30 PM',
      status: FaxStatus.delivered,
    ),
    FaxHistoryItemModel(
      id: '5',
      fileName: 'Form 8821.pdf',
      recipient: 'To: IRS Processing Center',
      dateTime: 'Apr 05, 2026 · 9:10 AM',
      status: FaxStatus.failed,
    ),
    FaxHistoryItemModel(
      id: '6',
      fileName: 'Form 1099-MISC.pdf',
      recipient: 'To: State Tax Department',
      dateTime: 'Apr 02, 2026 · 1:45 PM',
      status: FaxStatus.delivered,
    ),
    FaxHistoryItemModel(
      id: '7',
      fileName: 'W-2_Wage_Statement.pdf',
      recipient: 'To: IRS Processing Center',
      dateTime: 'Mar 28, 2026 · 11:00 AM',
      status: FaxStatus.delivered,
    ),
    FaxHistoryItemModel(
      id: '8',
      fileName: 'Form 4868_Extension.pdf',
      recipient: 'To: IRS',
      dateTime: 'Mar 22, 2026 · 3:15 PM',
      status: FaxStatus.delivered,
    ),
    FaxHistoryItemModel(
      id: '9',
      fileName: 'Schedule C_Profit_Loss.pdf',
      recipient: 'To: IRS Tax Office',
      dateTime: 'Mar 18, 2026 · 10:05 AM',
      status: FaxStatus.delivered,
    ),
    FaxHistoryItemModel(
      id: '10',
      fileName: 'Form 8962_PTC.pdf',
      recipient: 'To: IRS Processing Center',
      dateTime: 'Mar 12, 2026 · 4:50 PM',
      status: FaxStatus.delivered,
    ),
    FaxHistoryItemModel(
      id: '11',
      fileName: 'Form 8863_Education.pdf',
      recipient: 'To: IRS',
      dateTime: 'Mar 05, 2026 · 2:20 PM',
      status: FaxStatus.delivered,
    ),
    FaxHistoryItemModel(
      id: '12',
      fileName: 'Quarterly_Estimated_Tax.pdf',
      recipient: 'To: IRS Processing Center',
      dateTime: 'Feb 28, 2026 · 9:35 AM',
      status: FaxStatus.delivered,
    ),
  ];

  int get totalCount => allItems.length;
  int get deliveredCount =>
      allItems.where((i) => i.status == FaxStatus.delivered).length;
  int get sendingCount =>
      allItems.where((i) => i.status == FaxStatus.sending).length;
  int get failedCount =>
      allItems.where((i) => i.status == FaxStatus.failed).length;

  List<String> get filterTabs => [
        'All ($totalCount)',
        'Delivered ($deliveredCount)',
        'Sending ($sendingCount)',
        'Failed ($failedCount)',
      ];

  void setFilter(String filterKey) {
    selectedFilter = filterKey;
    update();
  }

  void toggleSearch() {
    isSearching = !isSearching;
    if (!isSearching) {
      searchController.clear();
    }
    update();
  }

  void onSearchChanged(String query) {
    update();
  }

  List<FaxHistoryItemModel> get filteredItems {
    final query = searchController.text.trim().toLowerCase();
    return allItems.where((item) {
      final matchesFilter = switch (selectedFilter) {
        'Delivered' => item.status == FaxStatus.delivered,
        'Sending' => item.status == FaxStatus.sending,
        'Failed' => item.status == FaxStatus.failed,
        _ => true,
      };

      if (!matchesFilter) return false;
      if (query.isEmpty) return true;

      return item.fileName.toLowerCase().contains(query) ||
          item.recipient.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
