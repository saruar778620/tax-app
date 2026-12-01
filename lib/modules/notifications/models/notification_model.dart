import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.category,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    this.isUnread = false,
  });

  final String id;
  final String title;
  final String description;
  final String timeAgo;
  final String category;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final bool isUnread;

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final type = (json['type'] ?? json['category'] ?? 'updates')
        .toString()
        .toLowerCase();
    final style = _styleFor(type);
    return NotificationModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      title: (json['title'] ?? 'Notification').toString(),
      description: (json['body'] ?? json['message'] ?? '').toString(),
      timeAgo: (json['createdAt'] ?? json['sentAt'] ?? '').toString(),
      category: _categoryFor(type),
      icon: style.$1,
      iconColor: style.$2,
      iconBgColor: style.$3,
      isUnread: json['isRead'] != true && json['read'] != true,
    );
  }

  NotificationModel copyWith({bool? isUnread}) {
    return NotificationModel(
      id: id,
      title: title,
      description: description,
      timeAgo: timeAgo,
      category: category,
      icon: icon,
      iconColor: iconColor,
      iconBgColor: iconBgColor,
      isUnread: isUnread ?? this.isUnread,
    );
  }

  static String _categoryFor(String type) {
    return switch (type) {
      'subscription' => 'Subscription',
      'fax' => 'Fax',
      _ => 'Updates',
    };
  }

  static (IconData, Color, Color) _styleFor(String type) {
    return switch (type) {
      'subscription' => (
          Icons.workspace_premium_outlined,
          const Color(0xFF8E44AD),
          const Color(0xFFF3EEFD),
        ),
      'fax' => (
          Icons.print_outlined,
          AppColors.cyan,
          const Color(0xFFE6F6FA),
        ),
      _ => (
          Icons.notifications_none_rounded,
          AppColors.ink,
          const Color(0xFFF2F4F7),
        ),
    };
  }
}
