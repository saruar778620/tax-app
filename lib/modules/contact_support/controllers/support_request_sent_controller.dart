import 'package:get/get.dart';

import '../../../routes/app_routes.dart';

class SupportRequestSentController extends GetxController {
  String email = '';
  String ticketNumber = '';

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments is Map) {
      email = arguments['email']?.toString() ?? '';
      ticketNumber = arguments['ticket']?.toString() ?? '';
    }
  }

  void backToProfile() {
    Get.offAllNamed(
      AppRoutes.home,
      arguments: const {'tabIndex': 3},
    );
  }
}