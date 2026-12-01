import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/tax_services_models.dart';

class StateAgencyInfoCard extends StatelessWidget {
  const StateAgencyInfoCard({super.key, required this.agency});

  final StateAgencyModel agency;

  @override
  Widget build(BuildContext context) {
    final rows = [
      (Icons.phone_outlined, 'Phone', agency.phone),
      (Icons.language, 'Website', agency.website),
      (Icons.location_on_outlined, 'Address', agency.address),
      (Icons.access_time, 'Hours', agency.hours),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F8FC),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(rows[i].$1, size: 17, color: AppColors.cyan),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rows[i].$2,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: AppColors.grey,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          rows[i].$3,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                        ),
                      ],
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
