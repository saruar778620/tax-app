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
}
