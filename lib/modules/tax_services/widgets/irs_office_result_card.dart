import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/tax_services_models.dart';

class IrsOfficeResultCard extends StatelessWidget {
  const IrsOfficeResultCard({
    super.key,
    required this.office,
    required this.onTap,
  });

  final IrsOfficeModel office;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
            boxShadow: const [
              BoxShadow(
                color: Color(0x080A2540),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: _image(),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      office.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      office.address,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 9.5,
                        color: AppColors.grey,
                      ),
                    ),
                    if (office.distance.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 12,
                            color: Color(0xFF008C83),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            office.distance,
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF008C83),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.lightGrey,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _image() {
    const width = 50.0;
    const height = 50.0;
    if (office.imageUrl.isEmpty) {
      return Image.asset(
        office.imageAsset,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
    }
    return Image.network(
      office.imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Image.asset(
        office.imageAsset,
        width: width,
        height: height,
        fit: BoxFit.cover,
      ),
    );
  }
}
