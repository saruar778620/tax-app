import 'dart:async';

import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/fax_models.dart';

class FaxController extends GetxController {
  int selectedDocTab = 0;
  int selectedDocIndex = 0;
  int historyFilterIndex = 0;

  String recipientName = 'IRS Tax Center';
  String faxNumber = '1-855-215-1627';
  String additionalNote = '';
  double sendingProgress = 0.65;
  Timer? _sendTimer;

  final List<String> historyFilters = const [
    'All',
    'Sending',
    'Delivered',
    'Failed',
  ];

  final List<FaxHistoryItem> historyItems = const [
    FaxHistoryItem(
      id: '1',
      title: 'Form 4868',
      recipient: 'IRS – Austin Center',
      timeAgo: 'Today · 9:14 AM',
      status: FaxStatus.failed,
      faxNumber: '+1 (855) 215-1627',
      pages: 4,
      confirmationId: 'FX-48680-FL',
    ),
    FaxHistoryItem(
      id: '2',
      title: 'Form 1040',
      recipient: 'IRS – Kansas City',
      timeAgo: 'Today · 8:02 AM',
      status: FaxStatus.sending,
      faxNumber: '+1 (855) 215-1627',
      pages: 8,
      confirmationId: 'FX-10402-SN',
    ),
    FaxHistoryItem(
      id: '3',
      title: 'W-9 Request',
      recipient: 'Brightside Accounting',
      timeAgo: 'Yesterday · 4:40 PM',
      status: FaxStatus.delivered,
      faxNumber: '+1 (415) 555-0199',
      pages: 6,
      confirmationId: 'FX-88421-ZQ',
    ),
    FaxHistoryItem(
      id: '4',
      title: 'Form 9465',
      recipient: 'IRS – Fresno',
      timeAgo: 'Nov 18 · 11:05 AM',
      status: FaxStatus.delivered,
      faxNumber: '+1 (855) 215-1627',
      pages: 3,
      confirmationId: 'FX-94650-DL',
    ),
    FaxHistoryItem(
      id: '5',
      title: 'Medical receipts.pdf',
      recipient: 'Dr. Patel Clinic',
      timeAgo: 'Nov 12 · 2:30 PM',
      status: FaxStatus.delivered,
      faxNumber: '+1 (415) 555-0142',
      pages: 2,
      confirmationId: 'FX-55120-DL',
    ),
  ];

  List<FaxHistoryItem> get filteredHistory {
    if (historyFilterIndex == 0) return historyItems;
    final target = FaxStatus.values[
        historyFilterIndex == 1 ? 1 : (historyFilterIndex == 2 ? 2 : 0)];
    return historyItems.where((e) => e.status == target).toList();
  }

  void selectDocTab(int index) {
    selectedDocTab = index;
    update();
  }

  void selectDoc(int index) {
    selectedDocIndex = index;
    update();
  }

  void selectHistoryFilter(int index) {
    historyFilterIndex = index;
    update();
  }

  void submitFaxDetails({
    required String name,
    required String number,
    required String note,
  }) {
    if (name.trim().isEmpty || number.trim().isEmpty) {
      AppSnackbar.showError(
        title: 'Add Fax Details',
        message: 'Please enter recipient name and fax number.',
      );
      return;
    }
    recipientName = name.trim();
    faxNumber = number.trim();
    additionalNote = note.trim();
    startSendingFax();
  }

  void startSendingFax() {
    sendingProgress = 0.65;
    Get.toNamed(AppRoutes.sendingFax);
    _sendTimer?.cancel();
    _sendTimer = Timer(const Duration(seconds: 2), () {
      sendingProgress = 1.0;
      update();
      Get.offNamed(AppRoutes.faxSent);
    });
  }

  @override
  void onClose() {
    _sendTimer?.cancel();
    super.onClose();
  }
}
