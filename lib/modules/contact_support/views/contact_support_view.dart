import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../controllers/contact_support_controller.dart';
import '../widgets/dashed_attachment_button.dart';
import '../widgets/support_contact_info_card.dart';
import '../widgets/support_header.dart';
import '../widgets/support_text_field.dart';

class ContactSupportView extends StatelessWidget {
  const ContactSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ContactSupportController>(
      builder: (controller) => Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
            ),
            SafeArea(
              child: Form(
                key: controller.formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SupportHeader(),
                      const SizedBox(height: 20),
                      const Text(
                        'How can we help?',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "Send us a message and we'll reply by email within 24 hours.",
                        style: TextStyle(fontSize: 12, color: AppColors.grey),
                      ),
                      const SizedBox(height: 16),
                      _buildTopicField(controller),
                      const SizedBox(height: 12),
                      SupportTextField(
                        label: 'Email',
                        controller: controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Icons.mail_outline,
                        validator: controller.validateEmail,
                      ),
                      const SizedBox(height: 12),
                      SupportTextField(
                        label: 'Message',
                        hint: 'Tell us how we can help...',
                        controller: controller.messageController,
                        maxLines: 5,
                        highlightBorder: true,
                        validator: controller.validateMessage,
                        onChanged: controller.updateMessage,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          '${controller.messageLength}/1000',
                          style: const TextStyle(
                            fontSize: 9,
                            color: AppColors.grey,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildAttachmentButton(controller),
                      const SizedBox(height: 10),
                      PrimaryButton(
                        label: 'Send Message',
                        height: 48,
                        onPressed: controller.submitMessage,
                      ),
                      const SizedBox(height: 10),
                      const SupportContactInfoCard(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopicField(ContactSupportController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Topic', style: TextStyle(fontSize: 12, color: AppColors.ink)),
        const SizedBox(height: 5),
        DropdownButtonFormField<String>(
          value: controller.topics.contains(controller.selectedTopic)
              ? controller.selectedTopic
              : null,
          items: controller.topics
              .map((topic) => DropdownMenuItem(value: topic, child: Text(topic)))
              .toList(),
          onChanged: controller.selectTopic,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: AppColors.border),
            ),
          ),
          style: const TextStyle(fontSize: 13, color: AppColors.ink),
          icon: const Icon(Icons.keyboard_arrow_down, size: 16),
        ),
      ],
    );
  }

  Widget _buildAttachmentButton(ContactSupportController controller) {
    return SizedBox(
      width: double.infinity,
      child: DashedAttachmentButton(
        onPressed: controller.showAttachmentNotice,
      ),
    );
  }
}