import 'dart:async';

import 'package:get/get.dart';

import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  Timer? _navigationTimer;

  @override
  void onReady() {
    super.onReady();
    _navigationTimer = Timer(
      const Duration(milliseconds: 1200),
      () => Get.offAllNamed(AppRoutes.onboarding),
    );
  }

  @override
  void onClose() {
    _navigationTimer?.cancel();
    super.onClose();
  }
}
