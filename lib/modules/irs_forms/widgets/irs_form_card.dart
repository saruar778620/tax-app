import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/irs_form_model.dart';

class IrsFormCard extends StatelessWidget {
  const IrsFormCard({
    super.key,
    required this.form,
    required this.isSaved,
    required this.onTap,
  });

  final IrsFormModel form;
  final bool isSaved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _formBadge(form.number),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      form.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    if (form.description.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        form.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isSaved ? Icons.check_circle : Icons.chevron_right,
                color: isSaved ? AppColors.cyan : AppColors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _formBadge(String number) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFFEF0F0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        number,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          color: AppColors.error,
        ),
      ),
    );
  }
}
