import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../models/notification_model.dart';

class NotificationsController extends GetxController {
  int selectedFilterIndex = 0;
  bool isSearchVisible = false;
  String searchQuery = '';

  final List<String> filters = const [
    'All',
    'Subscription',
    'Fax',
    'Updates',
  ];

  List<NotificationModel> notifications = const [
    NotificationModel(
      title: 'Free trial ends in 2 hours',
      description: 'Upgrade to keep unlimited AI answers.',
      timeAgo: '2 min',
      category: 'Subscription',
      icon: Icons.hourglass_empty_rounded,
      iconColor: Color(0xFFD49A1A),
      iconBgColor: Color(0xFFFEF6E6),
      isUnread: true,
    ),
    NotificationModel(
      title: 'Fax failed: Form 4868',
      description: 'The line was busy. Tap to retry.',
      timeAgo: '1 h',
      category: 'Fax',
      icon: Icons.print_outlined,
      iconColor: Color(0xFFD9534F),
      iconBgColor: Color(0xFFFDECEC),
      isUnread: true,
    ),
    NotificationModel(
      title: 'Fax delivered: W-9 Request',
      description: 'All 6 pages were delivered.',
      timeAgo: 'Yesterday',
      category: 'Fax',
      icon: Icons.check,
      iconColor: Color(0xFF2E9E6B),
      iconBgColor: Color(0xFFEAF8F0),
    ),
    NotificationModel(
      title: 'Subscription renews in 3 days',
      description: 'Premium Monthly · \$14.99 on Dec 16.',
      timeAgo: '2 days',
      category: 'Subscription',
      icon: Icons.workspace_premium_outlined,
      iconColor: Color(0xFF8E44AD),
      iconBgColor: Color(0xFFF3EEFD),
    ),
    NotificationModel(
      title: 'Payment received',
      description: 'Thanks! Your Premium plan is active.',
      timeAgo: 'Nov 16',
      category: 'Subscription',
      icon: Icons.credit_card_outlined,
      iconColor: AppColors.cyan,
      iconBgColor: Color(0xFFE6F6FA),
    ),
    NotificationModel(
      title: 'App update 1.2',
      description: 'Faster fax sending and a new documents screen.',
      timeAgo: 'Nov 11',
      category: 'Updates',
      icon: Icons.notifications_none_rounded,
      iconColor: AppColors.ink,
      iconBgColor: Color(0xFFF2F4F7),
    ),
  ];

  List<NotificationModel> get filteredNotifications {
    var list = selectedFilterIndex == 0
        ? notifications
        : notifications
            .where((item) => item.category == filters[selectedFilterIndex])
            .toList();

    final query = searchQuery.trim().toLowerCase();
    if (query.isNotEmpty) {
      list = list.where((item) {
        return item.title.toLowerCase().contains(query) ||
            item.description.toLowerCase().contains(query);
      }).toList();
    }
    return list;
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

  void markAllAsRead() {
    notifications = notifications
        .map((item) => item.isUnread ? item.copyWith(isUnread: false) : item)
        .toList();
    update();
  }

  void selectFilter(int index) {
    if (selectedFilterIndex == index) return;
    selectedFilterIndex = index;
    update();
  }

  void markAsRead(NotificationModel target) {
    final index = notifications.indexOf(target);
    if (index == -1 || !notifications[index].isUnread) return;
    final updated = List<NotificationModel>.from(notifications);
    updated[index] = updated[index].copyWith(isUnread: false);
    notifications = updated;
    update();
  }
}
