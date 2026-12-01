export 'recent_activity_model.dart';

import '../../../core/constants/app_assets.dart';
import 'recent_activity_model.dart';

String _text(dynamic value, [String fallback = '']) {
  if (value is String) return value;
  if (value is num) return value.toString();
  return fallback;
}

Map<String, dynamic> _map(dynamic value) =>
    value is Map<String, dynamic> ? value : <String, dynamic>{};

List<dynamic> _list(dynamic value) => value is List ? value : <dynamic>[];

String _timeRemaining(dynamic value) {
  final raw = _text(value);
  if (raw.isEmpty) return '';
  final end = DateTime.tryParse(raw);
  if (end == null) return raw;
  final remaining = end.toLocal().difference(DateTime.now());
  if (remaining.isNegative) return 'Trial ended';
  if (remaining.inDays > 0) return '${remaining.inDays} days left';
  if (remaining.inHours > 0) return '${remaining.inHours} hours left';
  return '${remaining.inMinutes} minutes left';
}

String _usageText(dynamic value) {
  final usage = _map(value);
  if (usage['unlimited'] == true) return 'Unlimited chats';
  final used = usage['chatsUsed'] ?? usage['used'] ?? usage['usedCount'];
  final limit = usage['chatsLimit'] ?? usage['limit'] ?? usage['total'];
  final left = usage['chatsLeft'] ?? usage['remaining'];
  if (used != null && limit != null) {
    final remaining = left == null ? '' : ' · $left left';
    return '$used of $limit chats used$remaining';
  }
  return value is String ? value : '';
}

class TaxResourceModel {
  const TaxResourceModel({
    required this.category,
    required this.title,
    required this.tag,
    required this.readTime,
    this.imageUrl = '',
    this.imageAsset = AppAssets.taxResource2,
  });

  final String category;
  final String title;
  final String tag;
  final String readTime;
  final String imageUrl;
  final String imageAsset;

  factory TaxResourceModel.fromJson(Map<String, dynamic> json) {
    final rawCategory = json['categoryName'] ?? json['category'];
    final category = rawCategory is Map<String, dynamic>
        ? _text(rawCategory['name'])
        : _text(rawCategory);
    final rawTag = json['tag'] ?? rawCategory;
    final tag = rawTag is Map<String, dynamic>
        ? _text(rawTag['name'], category)
        : _text(rawTag, category);
    return TaxResourceModel(
      category: category,
      title: _text(json['title'], 'Tax resource'),
      tag: tag,
      readTime: _text(json['readTime'] ?? json['readingTime']),
      imageUrl: _text(
        json['imageUrl'] ?? json['coverUrl'] ?? json['coverImage'] ?? json['thumbnail'],
      ),
    );
  }
}

class HomeData {
  const HomeData({
    required this.userName,
    required this.greetingLabel,
    required this.notificationCount,
    required this.trialRemaining,
    required this.planTitle,
    required this.planSubtitle,
    required this.usageSummary,
    required this.suggestions,
    required this.recentActivities,
    required this.resourceCategories,
    required this.resources,
  });

  final String userName;
  final String greetingLabel;
  final int notificationCount;
  final String trialRemaining;
  final String planTitle;
  final String planSubtitle;
  final String usageSummary;
  final List<String> suggestions;
  final List<RecentActivityModel> recentActivities;
  final List<String> resourceCategories;
  final List<TaxResourceModel> resources;

  factory HomeData.fromJson(Map<String, dynamic> response) {
    final nested = response['home'] ?? response['data'];
    final data = _map(nested).isNotEmpty ? _map(nested) : response;
    final greeting = _map(data['greeting']);
    final banner = _map(data['planBanner']);
    final subscription = _map(data['subscription'] ?? data['plan']);
    final suggestionsData = data['suggestions'];
    final suggestionList = suggestionsData is Map<String, dynamic>
        ? _list(suggestionsData['questions']).isNotEmpty
            ? _list(suggestionsData['questions'])
            : _list(suggestionsData['tools'])
        : _list(suggestionsData);
    final activities = _list(data['recentChats'] ?? data['recentActivities']);
    final resources = _list(data['articles'] ?? data['resources'])
        .whereType<Map<String, dynamic>>()
        .map(TaxResourceModel.fromJson)
        .toList();
    final categories = _list(data['articleCategories'] ?? data['categories'])
        .map((item) => item is Map<String, dynamic>
            ? _text(item['name'] ?? item['title'])
            : _text(item))
        .where((name) => name.isNotEmpty)
        .toSet()
        .toList();
    for (final resource in resources) {
      if (resource.category.isNotEmpty && !categories.contains(resource.category)) {
        categories.add(resource.category);
      }
    }
    final unread = data['unreadNotifications'] ??
        data['unreadNotificationCount'] ??
        data['notificationCount'];
    final greetingText = _text(data['greeting']);
    final greetingParts = greetingText.split(',');
    final greetingName = greetingParts.length > 1
        ? greetingParts.last.trim()
        : 'there';
    final greetingLabel = greetingParts.length > 1
        ? greetingParts.first.trim()
        : greetingText;
    return HomeData(
      userName: _text(
        data['userName'] ?? greeting['name'] ?? greeting['userName'],
        greetingName,
      ),
      greetingLabel: _text(
        greeting['text'] ?? greeting['label'] ?? greeting['message'],
        greetingLabel.isEmpty ? 'Welcome back 🙌' : greetingLabel,
      ),
      notificationCount: unread is int ? unread : int.tryParse('$unread') ?? 0,
      trialRemaining: _timeRemaining(
        data['trialRemaining'] ?? banner['trialEndsAt'] ??
            subscription['timeRemaining'] ?? subscription['remaining'],
      ),
      planTitle: _text(
        banner['title'] ?? data['planTitle'] ?? subscription['planName'],
        'Free Trial Active',
      ),
      planSubtitle: _text(
        banner['subtitle'] ?? data['planSubtitle'] ?? subscription['status'],
        'Enjoy Premium features',
      ),
      usageSummary: _usageText(data['usage'] ?? data['usageSummary']),
      suggestions: suggestionList.map((item) {
        return item is Map<String, dynamic>
            ? _text(item['text'] ?? item['question'] ?? item['title'])
            : _text(item);
      }).where((item) => item.isNotEmpty).toList(),
      recentActivities: activities
          .whereType<Map<String, dynamic>>()
          .map(RecentActivityModel.fromJson)
          .toList(),
      resourceCategories: ['All', ...categories],
      resources: resources,
    );
  }
}
