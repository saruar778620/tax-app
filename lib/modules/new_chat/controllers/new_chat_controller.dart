import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../../ai_chat/services/ai_chat_service.dart';
import '../../home/models/home_models.dart';

class NewChatController extends GetxController {
  final AiChatService _service = Get.find<AiChatService>();
  List<RecentActivityModel> recentActivities = [];
  bool isLoadingRecentChats = false;

  @override
  void onInit() {
    super.onInit();
    fetchRecentChats();
  }

  Future<void> fetchRecentChats() async {
    isLoadingRecentChats = true;
    update();
    try {
      final response = await _service.getChats(limit: 3);
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not load recent chats.'
              : response.message,
        );
      }
      final data = response.data;
      final rawChats = data is List
          ? data
          : data is Map
              ? data['chats'] ?? data['items'] ?? const []
              : const [];
      recentActivities = rawChats is List
          ? rawChats
              .whereType<Map<String, dynamic>>()
              .map(RecentActivityModel.fromJson)
              .where((item) => item.id.isNotEmpty)
              .toList()
          : [];
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'AI Chat', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'AI Chat',
        message: 'Could not load recent chats. Please try again.',
      );
    } finally {
      isLoadingRecentChats = false;
      update();
    }
  }

  void startNewChat() {
    Get.toNamed(AppRoutes.aiChat);
  }

  void seeAllActivities() {
    Get.toNamed(AppRoutes.chatHistory);
  }
}
