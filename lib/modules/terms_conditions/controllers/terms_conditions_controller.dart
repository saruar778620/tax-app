import 'package:get/get.dart';

import '../../help_content/services/help_content_service.dart';
import '../models/terms_section_model.dart';

class TermsConditionsController extends GetxController {
  TermsConditionsController({this._service});

  final HelpContentService? _service;
  HelpContentService get service => _service ?? Get.find<HelpContentService>();

  TermsSectionModel section =
      const TermsSectionModel(title: 'Terms of Service', content: '');
  bool isLoading = false;

  List<String> get paragraphs => section.content
      .split('\n\n')
      .where((paragraph) => paragraph.trim().isNotEmpty)
      .toList();

  @override
  void onInit() {
    super.onInit();
    fetchTerms();
  }

  Future<void> fetchTerms() async {
    isLoading = true;
    update();
    try {
      final response = await service.getTerms();
      section = _sectionFromData(response.data, fallbackTitle: 'Terms of Service');
    } finally {
      isLoading = false;
      update();
    }
  }

  TermsSectionModel _sectionFromData(dynamic data, {required String fallbackTitle}) {
    final map = data is Map ? data : const <String, dynamic>{};
    return TermsSectionModel(
      title: (map['title'] ?? fallbackTitle).toString(),
      content: (map['body'] ?? map['content'] ?? '').toString(),
    );
  }
}
