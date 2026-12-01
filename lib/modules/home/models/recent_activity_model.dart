class RecentActivityModel {
  const RecentActivityModel({
    this.id = '',
    required this.title,
    required this.subtitle,
    required this.timeAgo,
  });

  final String id;
  final String title;
  final String subtitle;
  final String timeAgo;

  factory RecentActivityModel.fromJson(Map<String, dynamic> json) {
    return RecentActivityModel(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      title: (json['title'] ?? 'Recent chat').toString(),
      subtitle:
          (json['lastMessage'] ?? json['preview'] ?? json['subtitle'] ?? '')
              .toString(),
      timeAgo: _displayTime(json['timeAgo'] ?? json['updatedAt']),
    );
  }
}

String _displayTime(dynamic value) {
  final raw = value?.toString() ?? '';
  final date = DateTime.tryParse(raw);
  if (date == null) return raw;
  final elapsed = DateTime.now().difference(date.toLocal());
  if (elapsed.inMinutes < 1) return 'just now';
  if (elapsed.inHours < 1) return '${elapsed.inMinutes}m ago';
  if (elapsed.inDays < 1) return '${elapsed.inHours}h ago';
  return '${elapsed.inDays}d ago';
}
