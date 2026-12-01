import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tax_app/core/constants/app_assets.dart';

import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';

class TrialBannerCard extends StatelessWidget {
  const TrialBannerCard({
    super.key,
    required this.timeRemaining,
    this.title = 'Free Trial Active',
    this.subtitle = 'Enjoy Premium features',
    this.usageSummary = '',
  });

  final String timeRemaining;
  final String title;
  final String subtitle;
  final String usageSummary;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.trialEnded),
      child: Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [
            AppColors.darkBanner,
            AppColors.darkBanner,
            AppColors.darkBannerGlow,
          ],
          stops: [0.0, 0.65, 1.0],
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            AppAssets.goldCrown,
            width: 36,
            height: 36,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFFB8C7CE),
                      ),
                    ),
                    if (timeRemaining.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 16,
                            color: Color(0xFFB8C7CE),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            timeRemaining,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (usageSummary.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        usageSummary,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFFB8C7CE),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () => Get.toNamed(AppRoutes.upgrade),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.ink,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                child: const Text(
                  'Upgrade Plan',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
    );
  }
}
