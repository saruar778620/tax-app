import 'package:get/get.dart';

import '../../fax/controllers/fax_controller.dart';
import '../controllers/pdf_editor_controller.dart';

class PreviewEditBinding extends Bindings {
  @override
  void dependencies() {
    final arguments = _readArguments(Get.arguments);
    final documentId = (arguments['documentId'] ?? '').toString();
    if (documentId.isEmpty && Get.isRegistered<FaxController>()) {
      final faxController = Get.find<FaxController>();
      arguments['documentId'] = faxController.selectedDocumentId;
      arguments['documentName'] = faxController.selectedDocumentName;
    }
    Get.lazyPut(() => PdfEditorController(initialArguments: arguments));
  }

  Map<String, dynamic> _readArguments(dynamic value) {
    if (value is Map) return Map<String, dynamic>.from(value);
    if (value is String) {
      return value.startsWith('/')
          ? {'nextRoute': value}
          : {'documentId': value};
    }
    return {};
  }
}
