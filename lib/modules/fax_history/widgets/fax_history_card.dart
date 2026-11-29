import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/fax_history_item_model.dart';

class FaxHistoryCard extends StatelessWidget {
  const FaxHistoryCard({
    super.key,
    required this.item,
    this.onTap,
  });

  final FaxHistoryItemModel item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _buildStatusIcon(),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.fileName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.recipient,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.dateTime,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _buildStatusBadge(),
                const SizedBox(width: 6),
                const Icon(
                  Icons.chevron_right,
                  size: 18,
                  color: Color(0xFF94A3B8),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusIcon() {
    switch (item.status) {
      case FaxStatus.delivered:
        return Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: Color(0xFF0FB76B),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, size: 22, color: AppColors.white),
        );
      case FaxStatus.sending:
        return Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: Color(0xFFE0F2FE),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.near_me,
            size: 20,
            color: AppColors.ink,
          ),
        );
      case FaxStatus.failed:
        return Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: Color(0xFFF04438),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.close, size: 22, color: AppColors.white),
        );
    }
  }

  Widget _buildStatusBadge() {
    Color bgColor;
    Color textColor;

    switch (item.status) {
      case FaxStatus.delivered:
        bgColor = const Color(0xFFEBFDF2);
        textColor = const Color(0xFF039855);
      case FaxStatus.sending:
        bgColor = const Color(0xFFF1F5F9);
        textColor = const Color(0xFF334155);
      case FaxStatus.failed:
        bgColor = const Color(0xFFFEF3F2);
        textColor = const Color(0xFFD92D20);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        item.statusLabel,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }
}
