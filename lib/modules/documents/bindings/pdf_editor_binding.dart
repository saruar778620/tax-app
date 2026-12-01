import 'package:get/get.dart';

import '../controllers/pdf_editor_controller.dart';

class PdfEditorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PdfEditorController>(() => PdfEditorController());
  }
}
