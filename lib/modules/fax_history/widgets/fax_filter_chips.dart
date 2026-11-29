import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class FaxFilterChips extends StatelessWidget {
  const FaxFilterChips({
    super.key,
    required this.selectedFilter,
    required this.totalCount,
    required this.deliveredCount,
    required this.sendingCount,
    required this.failedCount,
    required this.onFilterSelected,
  });

  final String selectedFilter;
  final int totalCount;
  final int deliveredCount;
  final int sendingCount;
  final int failedCount;
  final ValueChanged<String> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final filters = [
      ('All', 'All ($totalCount)'),
      ('Delivered', 'Delivered ($deliveredCount)'),
      ('Sending', 'Sending ($sendingCount)'),
      ('Failed', 'Failed ($failedCount)'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: filters.map((filter) {
          final isSelected = selectedFilter == filter.$1;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () => onFilterSelected(filter.$1),
              borderRadius: BorderRadius.circular(999),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.ink
                      : const Color(0xFFE2F3F9),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  filter.$2,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected
                        ? AppColors.white
                        : const Color(0xFF334155),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
