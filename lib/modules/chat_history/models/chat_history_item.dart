class ChatHistoryItem {
  const ChatHistoryItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.period,
  });

  final String id;
  final String title;
  final String subtitle;
  final String timeAgo;
  final String period;

  factory ChatHistoryItem.fromJson(Map<String, dynamic> json) {
    final updatedAt = json['updatedAt'] ?? json['createdAt'];
    final date = DateTime.tryParse(updatedAt?.toString() ?? '')?.toLocal();
    return ChatHistoryItem(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      title: (json['title'] ?? 'New chat').toString(),
      subtitle: (json['preview'] ?? json['lastMessage'] ?? '').toString(),
      timeAgo: _timeAgo(date),
      period: _period(date),
    );
  }

  static String _timeAgo(DateTime? date) {
    if (date == null) return '';
    final difference = DateTime.now().difference(date);
    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes}m ago';
    if (difference.inDays < 1) return '${difference.inHours}h ago';
    if (difference.inDays < 7) return '${difference.inDays}d ago';
    return '${date.month}/${date.day}/${date.year}';
  }

  static String _period(DateTime? date) {
    if (date == null) return 'This Month';
    final now = DateTime.now();
    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return 'Today';
    }
    if (now.difference(date).inDays < 7) return 'This Week';
    if (date.year == now.year && date.month == now.month) return 'This Month';
    return 'Older';
  }
}
