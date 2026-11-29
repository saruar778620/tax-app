import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/contact_support_request_model.dart';

class ContactSupportController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController(text: 'keira@example.com');
  final messageController = TextEditingController();
  final List<String> topics = const [
    'Fax not delivered',
    'Subscription question',
    'Account help',
    'Other',
  ];

  String selectedTopic = 'Fax not delivered';
  int get messageLength => messageController.text.length;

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

  void submitMessage() {
    if (!(formKey.currentState?.validate() ?? false)) return;

    final request = ContactSupportRequestModel(
      topic: selectedTopic,
      email: emailController.text.trim(),
      message: messageController.text.trim(),
    );
    final ticket = DateTime.now()
        .millisecondsSinceEpoch
        .toString()
        .substring(5);
    Get.toNamed(
      AppRoutes.supportRequestSent,
      arguments: {
        'email': request.email,
        'ticket': 'TR-$ticket',
      },
    );
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Enter your email address.';
    if (!GetUtils.isEmail(email)) return 'Enter a valid email address.';
    return null;
  }

  String? validateMessage(String? value) {
    if (value == null || value.trim().isEmpty) return 'Write a message first.';
    return null;
  }

  @override
  void onClose() {
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }
}