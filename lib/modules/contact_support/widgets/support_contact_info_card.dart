import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class SupportContactInfoCard extends StatelessWidget {
  const SupportContactInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x100A2540), blurRadius: 12, offset: Offset(0, 4)),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ContactLine(
            icon: Icons.mail_outline,
            text: 'support@taxreliefgpt.com',
          ),
          SizedBox(height: 7),
          _ContactLine(
            icon: Icons.access_time_rounded,
            text: 'Mon–Fri, 9 AM – 6 PM ET',
          ),
        ],
      ),
    );
  }
}

class _ContactLine extends StatelessWidget {
  const _ContactLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.cyan),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 13, color: AppColors.ink)),
      ],
    );
  }
}