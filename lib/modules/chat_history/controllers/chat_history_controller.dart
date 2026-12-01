import 'dart:async';

import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../routes/app_routes.dart';
import '../../ai_chat/services/ai_chat_service.dart';
import '../mixins/chat_history_mutations_mixin.dart';
import '../models/chat_history_item.dart';

class ChatHistoryController extends GetxController
    with ChatHistoryMutationsMixin {
  final AiChatService _service = Get.find<AiChatService>();
  final List<String> filters = const ['All', 'Today', 'This Week', 'This Month'];

  @override
  List<ChatHistoryItem> items = [];
  int selectedFilterIndex = 0;
  String searchQuery = '';
  bool isLoading = false;
  @override
  bool isPreviewingDelete = false;
  String? loadError;
  Timer? _searchTimer;
  int _requestNumber = 0;

  @override
  AiChatService get chatApi => _service;

  List<ChatHistoryItem> get filteredItems => items;

  @override
  void onInit() {
    super.onInit();
    fetchChats();
  }

  @override
  Future<void> fetchChats() async {
    final requestNumber = ++_requestNumber;
    isLoading = true;
    loadError = null;
    update();
    try {
      final response = await chatApi.getChats(
        range: _apiRange,
        search: searchQuery,
      );
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load chat history.'
              : response.message,
        );
      }
      final payload = response.data;
      final rawItems = payload is List
          ? payload
          : payload is Map
              ? payload['chats'] ?? payload['items'] ?? const []
              : const [];
      if (requestNumber != _requestNumber) return;
      items = rawItems is List
          ? rawItems
              .whereType<Map<String, dynamic>>()
              .map(ChatHistoryItem.fromJson)
              .where((item) => item.id.isNotEmpty)
              .toList()
          : [];
    } on ApiException catch (error) {
      if (requestNumber == _requestNumber) loadError = error.message;
    } catch (_) {
      if (requestNumber == _requestNumber) {
        loadError = 'Could not load chat history. Please try again.';
      }
    } finally {
      if (requestNumber == _requestNumber) {
        isLoading = false;
        update();
      }
    }
  }

  String get _apiRange {
    switch (selectedFilterIndex) {
      case 1:
        return 'today';
      case 2:
        return 'week';
      case 3:
        return 'month';
      default:
        return 'all';
    }
  }

  void selectFilter(int index) {
    if (index < 0 || index >= filters.length || index == selectedFilterIndex) {
      return;
    }
    selectedFilterIndex = index;
    fetchChats();
  }

  void updateSearch(String value) {
    searchQuery = value;
    update();
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 350), fetchChats);
  }

  void openConversation(ChatHistoryItem item) {
    Get.toNamed(
      AppRoutes.aiChatConversation,
      arguments: {'chatId': item.id, 'title': item.title},
    );
  }

  @override
  void onClose() {
    _searchTimer?.cancel();
    super.onClose();
  }
}
