import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class FeatureCardModel {
  const FeatureCardModel({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    required this.iconBgColor,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;
  final Color iconBgColor;
}

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({super.key});

  static const _features = [
    FeatureCardModel(
      icon: Icons.search_rounded,
      title: 'Deduction Finder',
      subtitle: 'Write-offs, credits &\ndeductions',
      iconColor: Color(0xFFD49A1A),
      iconBgColor: Color(0xFFFEF6E6),
    ),
    FeatureCardModel(
      icon: Icons.description_outlined,
      title: 'Document Summary',
      subtitle: 'W-2, 1099, receipts & forms',
      iconColor: AppColors.cyan,
      iconBgColor: Color(0xFFE6F6FA),
    ),
    FeatureCardModel(
      icon: Icons.settings_outlined,
      title: 'Tax Strategy',
      subtitle: 'Year-end planning & savings',
      iconColor: Color(0xFF8E44AD),
      iconBgColor: Color(0xFFF3EEFD),
    ),
    FeatureCardModel(
      icon: Icons.calendar_today_outlined,
      title: 'Filing Assistant',
      subtitle: 'Step-by-step bracket guide',
      iconColor: AppColors.cyan,
      iconBgColor: Color(0xFFE6F6FA),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: _features.map(_buildCard).toList(),
    );
  }

  Widget _buildCard(FeatureCardModel item) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0A2540),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: item.iconBgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(item.icon, color: item.iconColor, size: 18),
          ),
          const Spacer(),
          Text(
            item.title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            item.subtitle,
            style: const TextStyle(
              fontSize: 11,
              height: 1.3,
              color: AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
