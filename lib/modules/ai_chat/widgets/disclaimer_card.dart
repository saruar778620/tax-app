import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class DisclaimerItem {
  const DisclaimerItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

class DisclaimerCard extends StatelessWidget {
  const DisclaimerCard({super.key});

  static const _items = [
    DisclaimerItem(
      icon: Icons.help_outline_rounded,
      title: 'Not professional advice',
      description:
          'Answers are general guidance, not legal, financial or\ntax advice.',
    ),
    DisclaimerItem(
      icon: Icons.check_circle_outline_rounded,
      title: 'Double-check important decisions',
      description:
          'Confirm with a licensed tax professional or the IRS.',
    ),
    DisclaimerItem(
      icon: Icons.shield_outlined,
      title: 'Keep sensitive info private',
      description:
          'Never share your SSN, bank or card numbers in chat.',
    ),
    DisclaimerItem(
      icon: Icons.access_time_rounded,
      title: 'Rules change',
      description:
          'Tax laws change and your situation may differ.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0A2540),
            blurRadius: 14,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          for (int i = 0; i < _items.length; i++) ...[
            _DisclaimerRow(item: _items[i]),
            if (i < _items.length - 1) const SizedBox(height: 18),
          ],
        ],
      ),
    );
  }
}

class _DisclaimerRow extends StatelessWidget {
  const _DisclaimerRow({required this.item});

  final DisclaimerItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: AppColors.paleCyan,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(item.icon, color: AppColors.cyan, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                item.description,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: AppColors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
