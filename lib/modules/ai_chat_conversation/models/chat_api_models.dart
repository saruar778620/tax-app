import 'chat_message_model.dart';

class AiChatSuggestionsModel {
  const AiChatSuggestionsModel({
    required this.questions,
    required this.disclaimerRequired,
  });

  final List<String> questions;
  final bool disclaimerRequired;

  factory AiChatSuggestionsModel.fromJson(dynamic value) {
    final data = _map(value);
    final questions = data['questions'] is List
        ? (data['questions'] as List)
            .where((item) => item != null)
            .map((item) => item.toString())
            .toList()
        : <String>[];
    return AiChatSuggestionsModel(
      questions: questions,
      disclaimerRequired: data['disclaimerRequired'] == true,
    );
  }
}

class ChatApiPayload {
  const ChatApiPayload({
    required this.chatId,
    required this.title,
    required this.messages,
    required this.usage,
  });

  final String? chatId;
  final String? title;
  final List<ChatMessageModel> messages;
  final Map<String, dynamic> usage;

  factory ChatApiPayload.fromConversation(dynamic value) {
    final data = _map(value);
    final chat = _map(data['chat']);
    return ChatApiPayload(
      chatId: _string(chat['id'] ?? chat['_id'] ?? data['chatId']),
      title: _string(chat['title']),
      messages: _messages(data['messages'] ?? chat['messages']),
      usage: _map(data['usage']),
    );
  }

  factory ChatApiPayload.fromMessageResponse(dynamic value) {
    final data = _map(value);
    final chat = _map(data['chat']);
    final rawMessages = data['messages'];
    final messages = rawMessages is List
        ? _messages(rawMessages)
        : _messages([
            data['userMessage'],
            data['assistantMessage'] ?? data['message'],
          ]);
    return ChatApiPayload(
      chatId: _string(chat['id'] ?? chat['_id'] ?? data['chatId']),
      title: _string(chat['title']),
      messages: messages,
      usage: _map(data['usage']),
    );
  }

  static List<ChatMessageModel> _messages(dynamic value) {
    if (value is! List) return [];
    return value
        .whereType<Map<String, dynamic>>()
        .map(ChatMessageModel.fromJson)
        .toList();
  }
}

Map<String, dynamic> _map(dynamic value) =>
    value is Map<String, dynamic> ? value : <String, dynamic>{};

String? _string(dynamic value) =>
    value == null || value.toString().isEmpty ? null : value.toString();
