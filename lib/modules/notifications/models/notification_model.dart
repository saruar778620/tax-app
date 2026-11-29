import 'package:flutter/material.dart';

class NotificationModel {
  const NotificationModel({
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.category,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    this.isUnread = false,
  });

  final String title;
  final String description;
  final String timeAgo;
  final String category;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final bool isUnread;

  NotificationModel copyWith({bool? isUnread}) {
    return NotificationModel(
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
}
