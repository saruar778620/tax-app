import 'package:get/get.dart';

class AppController extends GetxController {
  bool isLoading = false;

  void setLoading(bool value) {
    if (isLoading == value) return;
    isLoading = value;
    update();
  }
}
