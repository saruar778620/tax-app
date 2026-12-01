import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/fax_models.dart';
import '../services/fax_service.dart';

class FaxController extends GetxController {
  FaxController({this._service});

  final FaxService? _service;
  FaxService get service => _service ?? Get.find<FaxService>();

  int selectedDocTab = 0;
  int selectedDocIndex = 0;
  int historyFilterIndex = 0;
  String selectedDocumentId = '';
  String selectedDocumentName = '';
  String recipientName = '';
  String faxNumber = '';
  String additionalNote = '';
  double sendingProgress = 0;
  bool isSending = false;
  bool isHistoryLoading = false;
  String? historyError;
  FaxHistoryItem? activeFax;
  List<FaxHistoryItem> historyItems = [];

  final List<String> historyFilters = const [
    'All',
    'Sending',
    'Delivered',
    'Failed',
  ];

  List<FaxHistoryItem> get filteredHistory {
    if (historyFilterIndex == 0) return historyItems;
    final status = switch (historyFilterIndex) {
      1 => FaxStatus.sending,
      2 => FaxStatus.delivered,
      _ => FaxStatus.failed,
    };
    return historyItems.where((item) => item.status == status).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchFaxes();
  }

  Future<void> fetchFaxes() async {
    isHistoryLoading = true;
    historyError = null;
    update();
    try {
      final response = await service.getFaxes();
      historyItems = _readList(response.data)
          .whereType<Map>()
          .map((item) => FaxHistoryItem.fromJson(Map<String, dynamic>.from(item)))
          .where((item) => item.id.isNotEmpty)
          .toList();
    } catch (error) {
      historyError = error.toString();
    } finally {
      isHistoryLoading = false;
      update();
    }
  }

  Future<void> submitFaxDetails({
    required String name,
    required String number,
    required String note,
  }) async {
    if (selectedDocumentId.isEmpty) {
      _showError('Select a document before sending the fax.');
      return;
    }
    if (name.trim().isEmpty || number.trim().isEmpty) {
      _showError('Please enter recipient name and fax number.');
      return;
    }

    recipientName = name.trim();
    faxNumber = number.trim();
    additionalNote = note.trim();
    isSending = true;
    sendingProgress = .2;
    update();
    Get.toNamed(AppRoutes.sendingFax);

    try {
      final response = await service.sendFax(
        documentId: selectedDocumentId,
        recipientName: recipientName,
        faxNumber: faxNumber,
        note: additionalNote,
      );
      activeFax = _readFax(response.data);
      sendingProgress = 1;
      await fetchFaxes();
      Get.offNamed(AppRoutes.faxSent);
    } catch (error) {
      _showError(error.toString());
      Get.offNamed(AppRoutes.faxFailed, arguments: activeFax);
    } finally {
      isSending = false;
      update();
    }
  }

  Future<void> retryFax(FaxHistoryItem item) async {
    activeFax = item;
    isSending = true;
    sendingProgress = .2;
    update();
    Get.toNamed(AppRoutes.sendingFax);
    try {
      final response = await service.retryFax(item.id, faxNumber: item.faxNumber);
      activeFax = _readFax(response.data) ?? item;
      sendingProgress = 1;
      await fetchFaxes();
      Get.offNamed(AppRoutes.faxSent);
    } catch (error) {
      _showError(error.toString());
      Get.offNamed(AppRoutes.faxFailed, arguments: item);
    } finally {
      isSending = false;
      update();
    }
  }

  void selectDocument(String id, String name, int index) {
    selectedDocumentId = id;
    selectedDocumentName = name;
    selectedDocIndex = index;
    update();
  }

  void selectDocTab(int index) {
    selectedDocTab = index;
    update();
  }

  void selectHistoryFilter(int index) {
    historyFilterIndex = index;
    fetchFaxes();
  }

  FaxHistoryItem? _readFax(dynamic data) {
    if (data is Map) return FaxHistoryItem.fromJson(Map<String, dynamic>.from(data));
    return null;
  }

  List<dynamic> _readList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      final items = data['items'] ?? data['faxes'];
      if (items is List) return items;
    }
    return [];
  }

  void _showError(String message) {
    AppSnackbar.showError(title: 'Fax', message: message);
  }
}
