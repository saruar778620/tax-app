import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';

class PlanToggleHeader extends StatelessWidget {
  const PlanToggleHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isAnnual,
    required this.onToggle,
  });

  final String title;
  final String subtitle;
  final bool isAnnual;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          AppAssets.goldCrown,
          width: 116,
          height: 116,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 14),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            height: 1.12,
            color: AppColors.white,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13,
            height: 1.4,
            color: Color(0xFFD0E7EE),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _pill('Monthly Plan', !isAnnual, () => onToggle(false)),
            const SizedBox(width: 10),
            _pill('Annual Plan', isAnnual, () => onToggle(true)),
          ],
        ),
      ],
    );
  }

  Widget _pill(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF1A1E24) : AppColors.white,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: active ? AppColors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }
}
