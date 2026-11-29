import 'package:get/get.dart';

import '../controllers/support_request_sent_controller.dart';

class SupportRequestSentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SupportRequestSentController>(
      () => SupportRequestSentController(),
    );
  }
}