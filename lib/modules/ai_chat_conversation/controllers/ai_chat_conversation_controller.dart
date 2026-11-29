import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../models/chat_message_model.dart';
import '../widgets/out_of_credits_dialog.dart';

class AiChatConversationController extends GetxController {
  final TextEditingController messageController = TextEditingController();

  final String userName = 'Kazuto';
  int remainingCredits = 1;
  final List<String> suggestions = const [
    'How can I reduce my income tax?',
    'Tax deduction?',
  ];

  final List<ChatMessageModel> messages = [
    const ChatMessageModel(
      text:
          'Can you explain how standard deductions and write-offs lower my taxable income?',
      isUser: true,
      time: '9:41 AM',
    ),
    const ChatMessageModel(
      text:
          'Tax deductions directly reduce your Adjusted Gross Income (AGI). If you make \$85,000 and claim the \$14,600 standard deduction, your taxable base drops to \$70,400, saving you thousands in higher tax brackets.',
      isUser: false,
      bracketSummary: TaxBracketSummary(
        title: '2024 TAX BRACKET\nFLOW',
        totalGross: '\$85,000',
        taxableIncome: '\$70,400',
        deductionLabel: 'Standard Deduction applied',
        deductionAmount: '-\$14,600',
      ),
    ),
    const ChatMessageModel(
      text: 'Give me a real-world example for mileage write-offs.',
      isUser: true,
      time: '9:41 AM',
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    final arg = Get.arguments;
    if (arg is String && arg.trim().isNotEmpty) {
      sendMessage(arg.trim());
    }
  }

  void selectSuggestion(String text) {
    messageController.text = text;
    update();
  }

  void startFreshChat() {
    messages.clear();
    messageController.clear();
    update();
  }

  void sendMessage([String? overrideText]) {
    final text = (overrideText ?? messageController.text).trim();
    if (text.isEmpty) return;

    if (remainingCredits <= 0) {
      showOutOfCreditsDialog();
      return;
    }

    remainingCredits--;
    messages.add(ChatMessageModel(text: text, isUser: true, time: '9:41 AM'));
    messages.add(
      ChatMessageModel(
        text:
            'Thanks for asking about "$text". Connect the AI API to get live tax guidance.',
        isUser: false,
      ),
    );
    messageController.clear();
    update();
  }

  void showOutOfCreditsDialog() {
    Get.dialog(
      OutOfCreditsDialog(
        onUpgrade: () {
          Get.back();
          Get.toNamed(AppRoutes.upgrade);
        },
      ),
      barrierColor: Colors.black.withValues(alpha: 0.2),
    );
  }

  void openHistory() => Get.toNamed(AppRoutes.chatHistory);

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
