import 'package:get/get.dart';

import '../controllers/fax_history_controller.dart';

class FaxHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FaxHistoryController>(
      () => FaxHistoryController(),
    );
  }
}
