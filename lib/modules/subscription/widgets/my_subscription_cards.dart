import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../models/subscription_models.dart';

class ActivePlanCard extends StatelessWidget {
  const ActivePlanCard({super.key, required this.subscription});

  final CurrentSubscriptionModel subscription;

  @override
  Widget build(BuildContext context) {
    final isActive = subscription.status.toLowerCase() == 'active';
    final billingLabel = subscription.isTrial ? 'Trial ends' : 'Next billing';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0A495C), Color(0xFF158DB2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(AppAssets.kingCrown, width: 20, height: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  subscription.planName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                  ),
                ),
              ),
              _StatusBadge(label: subscription.status, isActive: isActive),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                subscription.price.isEmpty ? '—' : subscription.price,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                subscription.billingCycle,
                style: const TextStyle(fontSize: 13, color: Color(0xFFCDE9F3)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '$billingLabel: ${subscription.renewsAt}',
            style: const TextStyle(fontSize: 12, color: Color(0xFFD6EEF6)),
          ),
        ],
      ),
    );
  }
}

class BillingDetailsCard extends StatelessWidget {
  const BillingDetailsCard({super.key, required this.subscription});

  final CurrentSubscriptionModel subscription;

  @override
  Widget build(BuildContext context) {
    final rows = <(String, String)>[
      ('Started', subscription.startedAt),
      (subscription.isTrial ? 'Trial ends' : 'Next billing', subscription.renewsAt),
      ('Auto-renew', subscription.autoRenew == null
          ? '—'
          : subscription.autoRenew! ? 'On' : 'Off'),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 13),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(rows[i].$1, style: const TextStyle(fontSize: 13, color: AppColors.grey)),
                  Text(
                    rows[i].$2,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),
            if (i < rows.length - 1)
              const Divider(height: 1, color: AppColors.border),
          ],
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label, required this.isActive});

  final String label;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? const Color(0xFF4CD995) : AppColors.gold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }
}
