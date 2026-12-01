import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../../help_content/services/help_content_service.dart';

class ContactSupportController extends GetxController {
  ContactSupportController({this._service});

  final HelpContentService? _service;
  HelpContentService get service => _service ?? Get.find<HelpContentService>();

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final messageController = TextEditingController();
  final List<_SupportTopic> _topics = [];
  String selectedTopic = '';

  List<String> get topics => _topics.map((topic) => topic.name).toList();
  int get messageLength => messageController.text.length;

  @override
  void onInit() {
    super.onInit();
    fetchTopics();
  }

  Future<void> fetchTopics() async {
    try {
      final response = await service.getSupportTopics();
      _topics
        ..clear()
        ..addAll(
          _readList(response.data)
              .whereType<Map>()
              .map((item) => _SupportTopic.fromJson(Map<String, dynamic>.from(item)))
              .where((topic) => topic.code.isNotEmpty)
              .toList(),
        );
      if (selectedTopic.isEmpty && _topics.isNotEmpty) {
        selectedTopic = _topics.first.name;
      }
    } catch (error) {
      AppSnackbar.showError(title: 'Support', message: error.toString());
    } finally {
      update();
    }
  }

  void selectTopic(String? topic) {
    if (topic == null) return;
    selectedTopic = topic;
    update();
  }

  void updateMessage(String _) => update();

  void showAttachmentNotice() {
    AppSnackbar.showError(
      title: 'Attachment unavailable',
      message: 'You can send your message without a screenshot.',
    );
  }

  Future<void> submitMessage() async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    final topic = _topics
        .where((item) => item.name == selectedTopic)
        .cast<_SupportTopic?>()
        .firstOrNull;
    if (topic == null) {
      AppSnackbar.showError(title: 'Support', message: 'Select a support topic.');
      return;
    }

    try {
      final response = await service.createSupportTicket(
        topic: topic.code,
        email: emailController.text.trim(),
        message: messageController.text.trim(),
      );
      final number = response.data is Map
          ? ((response.data as Map)['number'] ?? '').toString()
          : '';
      Get.toNamed(
        AppRoutes.supportRequestSent,
        arguments: {'email': emailController.text.trim(), 'ticket': number},
      );
    } catch (error) {
      AppSnackbar.showError(title: 'Support', message: error.toString());
    }
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Enter your email address.';
    if (!GetUtils.isEmail(email)) return 'Enter a valid email address.';
    return null;
  }

  String? validateMessage(String? value) =>
      value == null || value.trim().isEmpty ? 'Write a message first.' : null;

  List<dynamic> _readList(dynamic data) {
    if (data is List) return data;
    if (data is Map && data['topics'] is List) return data['topics'] as List;
    return [];
  }

  @override
  void onClose() {
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }
}

class _SupportTopic {
  const _SupportTopic({required this.code, required this.name});

  final String code;
  final String name;

  factory _SupportTopic.fromJson(Map<String, dynamic> json) => _SupportTopic(
        code: (json['key'] ?? json['id'] ?? json['slug'] ?? '').toString(),
        name: (json['name'] ?? json['title'] ?? '').toString(),
      );
}
