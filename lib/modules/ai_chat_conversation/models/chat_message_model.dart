class ChatMessageModel {
  const ChatMessageModel({
    this.id = '',
    required this.text,
    required this.isUser,
    this.time = '',
    this.status = 'complete',
    this.feedback,
  });

  final String id;
  final String text;
  final bool isUser;
  final String time;
  final String status;
  final String? feedback;

  bool get isFailed =>
      const {'failed', 'error'}.contains(status.toLowerCase());

  ChatMessageModel copyWith({
    String? id,
    String? text,
    bool? isUser,
    String? time,
    String? status,
    String? feedback,
    bool clearFeedback = false,
  }) {
    return ChatMessageModel(
      id: id ?? this.id,
      text: text ?? this.text,
      isUser: isUser ?? this.isUser,
      time: time ?? this.time,
      status: status ?? this.status,
      feedback: clearFeedback ? null : feedback ?? this.feedback,
    );
  }

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    final role = (json['role'] ??
            json['sender'] ??
            json['senderType'] ??
            json['type'] ??
            '')
        .toString()
        .toLowerCase();
    final timeValue = json['createdAt'] ?? json['timestamp'] ?? json['time'];
    return ChatMessageModel(
      id: (json['id'] ?? json['_id'] ?? json['messageId'] ?? '').toString(),
      text: (json['content'] ?? json['text'] ?? json['message'] ?? '').toString(),
      isUser: json['isUser'] is bool
          ? json['isUser'] as bool
          : role == 'user' || role == 'human' || role == 'customer',
      time: _formatTime(timeValue),
      status: (json['status'] ?? 'complete').toString(),
      feedback: json['feedback']?.toString(),
    );
  }

  static String _formatTime(dynamic value) {
    if (value == null) return '';
    final date = DateTime.tryParse(value.toString());
    if (date == null) return value.toString();
    final local = date.toLocal();
    final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final minute = local.minute.toString().padLeft(2, '0');
    final period = local.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }
}
