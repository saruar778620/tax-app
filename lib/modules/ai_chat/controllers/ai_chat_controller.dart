import 'package:get/get.dart';

import '../../../core/network/api_exceptions.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../services/ai_chat_service.dart';

class AiChatController extends GetxController {
  final AiChatService _service = Get.find<AiChatService>();

  bool isAgreed = false;
  bool isSubmitting = false;
  String? initialQuestion;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments is String) {
      initialQuestion = arguments.trim();
    } else if (arguments is Map && arguments['initialQuestion'] is String) {
      initialQuestion = (arguments['initialQuestion'] as String).trim();
    }
  }

  void toggleAgreement() {
    if (isSubmitting) return;
    isAgreed = !isAgreed;
    update();
  }

  Future<void> startChatting() async {
    if (!isAgreed) {
      AppSnackbar.showError(
        title: 'AI Disclaimer',
        message: 'Please agree to the AI Disclaimer to continue.',
      );
      return;
    }
    if (isSubmitting) return;

    isSubmitting = true;
    update();
    try {
      final response = await _service.acceptDisclaimer();
      if (!response.success) {
        throw ApiException(
          message: response.message.isEmpty
              ? 'Could not save your AI disclaimer agreement.'
              : response.message,
        );
      }
      Get.toNamed(
        AppRoutes.aiChatConversation,
        arguments: initialQuestion,
      );
    } on ApiException catch (error) {
      AppSnackbar.showError(title: 'AI Chat', message: error.message);
    } catch (_) {
      AppSnackbar.showError(
        title: 'AI Chat',
        message: 'Could not start chat. Please try again.',
      );
    } finally {
      isSubmitting = false;
      update();
    }
  }
}
