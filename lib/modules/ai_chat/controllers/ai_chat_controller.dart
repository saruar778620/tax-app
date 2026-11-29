import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';

class AiChatController extends GetxController {
  bool isAgreed = false;

  void toggleAgreement() {
    isAgreed = !isAgreed;
    update();
  }

  void startChatting() {
    if (!isAgreed) {
      AppSnackbar.showError(
        title: 'AI Disclaimer',
        message: 'Please agree to the AI Disclaimer to continue.',
      );
      return;
    }
    Get.toNamed(AppRoutes.aiChatConversation);
  }
}
