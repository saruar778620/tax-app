import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../models/notification_model.dart';
import '../services/notifications_service.dart';

class NotificationsController extends GetxController {
  NotificationsController({this._service});

  final NotificationsService? _service;
  NotificationsService get service =>
      _service ?? Get.find<NotificationsService>();

  int selectedFilterIndex = 0;
  bool isSearchVisible = false;
  bool isLoading = false;
  String searchQuery = '';
  String? errorMessage;
  List<NotificationModel> notifications = [];

  final List<String> filters = const [
    'All',
    'Subscription',
    'Fax',
    'Updates',
  ];

  List<NotificationModel> get filteredNotifications {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return notifications;
    return notifications.where((item) {
      return item.title.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    isLoading = true;
    errorMessage = null;
    update();
    try {
      final response = await service.getNotifications(type: _selectedType);
      notifications = _readList(response.data)
          .whereType<Map>()
          .map(
            (item) => NotificationModel.fromJson(
              Map<String, dynamic>.from(item),
            ),
          )
          .where((item) => item.id.isNotEmpty)
          .toList();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      update();
    }
  }

  void toggleSearch() {
    isSearchVisible = !isSearchVisible;
    if (!isSearchVisible) searchQuery = '';
    update();
  }

  void updateSearchQuery(String value) {
    searchQuery = value;
    update();
  }

  Future<void> markAllAsRead() async {
    if (!notifications.any((item) => item.isUnread)) return;
    try {
      await service.markAllAsRead();
      notifications = notifications
          .map((item) => item.copyWith(isUnread: false))
          .toList();
      update();
    } catch (error) {
      AppSnackbar.showError(title: 'Notifications', message: error.toString());
    }
  }

  Future<void> selectFilter(int index) async {
    if (selectedFilterIndex == index) return;
    selectedFilterIndex = index;
    await fetchNotifications();
  }

  Future<void> markAsRead(NotificationModel target) async {
    if (!target.isUnread) return;
    final index = notifications.indexWhere((item) => item.id == target.id);
    if (index == -1) return;

    try {
      await service.markAsRead(target.id);
      notifications[index] = target.copyWith(isUnread: false);
      update();
    } catch (error) {
      AppSnackbar.showError(title: 'Notifications', message: error.toString());
    }
  }

  String get _selectedType {
    return switch (selectedFilterIndex) {
      1 => 'subscription',
      2 => 'fax',
      3 => 'updates',
      _ => 'all',
    };
  }

  List<dynamic> _readList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      final items = data['items'] ?? data['notifications'];
      if (items is List) return items;
    }
    return [];
  }
}
