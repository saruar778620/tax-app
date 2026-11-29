import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';

class GenericView extends StatelessWidget {
  const GenericView({super.key});

  @override
  Widget build(BuildContext context) {
    final title = _titleForRoute(Get.currentRoute);
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.ink,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.paleCyan,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.description_outlined,
                    size: 36, color: AppColors.cyan),
                const SizedBox(height: 12),
                Text(title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    )),
                const SizedBox(height: 8),
                const Text(
                  'This screen is ready for Figma-specific content and actions.',
                  style: TextStyle(color: AppColors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _titleForRoute(String route) {
    const titles = {
      '/forget-password': 'Forget Password',
      '/verification-code': 'Verification Code',
      '/reset-password': 'Reset Password',
      '/ai-chat': 'AI Chat',
      '/new-chat': 'New Chat',
      '/chat-history': 'Chat History',
      '/upgrade': 'Upgrade',
      '/choose-subscription': 'Choose Subscription',
      '/documents': 'Documents',
      '/tax-resources': 'Tax Resources',
      '/categories': 'Categories',
      '/articles': 'Articles',
      '/notifications': 'Notifications',
      '/saved-articles': 'Saved Articles',
      '/profile': 'My Profile',
      '/edit-profile': 'Edit Profile',
      '/terms': 'Terms & Conditions',
      '/privacy': 'Privacy Policy',
    };
    return titles[route] ?? 'TaxRelief';
  }
}
