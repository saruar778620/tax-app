import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class SubscriptionPlanCard extends StatelessWidget {
  const SubscriptionPlanCard({
    super.key,
    required this.price,
    required this.period,
    required this.features,
    this.title = 'Premium',
    this.isSelected = true,
    this.onTap,
  });

  final String title;
  final String price;
  final String period;
  final List<String> features;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF071E28) : const Color(0x4D073545),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? AppColors.gold.withValues(alpha: 0.75)
                : AppColors.gold.withValues(alpha: 0.35),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '/$period',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFFB5D3DC),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (features.isNotEmpty) const SizedBox(height: 16),
            for (int i = 0; i < features.length; i++) ...[
              Row(
                children: [
                  const Icon(Icons.check_circle, size: 18, color: AppColors.gold),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      features[i],
                      style: const TextStyle(fontSize: 13, color: AppColors.white),
                    ),
                  ),
                ],
              ),
              if (i < features.length - 1) const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}
