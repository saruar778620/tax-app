import 'package:get/get.dart';

import '../../help_content/services/help_content_service.dart';
import '../models/privacy_policy_model.dart';

class PrivacyPolicyController extends GetxController {
  PrivacyPolicyController({this._service});

  final HelpContentService? _service;
  HelpContentService get service => _service ?? Get.find<HelpContentService>();

  PrivacyPolicyModel section =
      const PrivacyPolicyModel(title: 'Privacy Policy', content: '');
  bool isLoading = false;

  List<String> get paragraphs => section.content
      .split('\n\n')
      .where((paragraph) => paragraph.trim().isNotEmpty)
      .toList();

  @override
  void onInit() {
    super.onInit();
    fetchPrivacy();
  }

  Future<void> fetchPrivacy() async {
    isLoading = true;
    update();
    try {
      final response = await service.getPrivacy();
      final map = response.data is Map
          ? Map<String, dynamic>.from(response.data as Map)
          : const <String, dynamic>{};
      section = PrivacyPolicyModel(
        title: (map['title'] ?? 'Privacy Policy').toString(),
        content: (map['body'] ?? map['content'] ?? '').toString(),
      );
    } finally {
      isLoading = false;
      update();
    }
  }
}
