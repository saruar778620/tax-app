import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/circular_back_button.dart';
import '../controllers/fax_history_controller.dart';

class FaxHistoryHeader extends StatelessWidget {
  const FaxHistoryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FaxHistoryController>(
      builder: (controller) => Column(
        children: [
          Row(
            children: [
              CircularBackButton(
                onPressed: () => Get.back(),
                size: 40,
                iconSize: 18,
              ),
              const SizedBox(width: 16),
              const Text(
                'Fax History',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: controller.toggleSearch,
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Icon(
                    controller.isSearching ? Icons.close : Icons.search,
                    size: 20,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
          if (controller.isSearching) ...[
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: TextField(
                controller: controller.searchController,
                autofocus: true,
                onChanged: controller.onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Search fax history...',
                  hintStyle: const TextStyle(
                    fontSize: 13,
                    color: AppColors.grey,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 18,
                    color: AppColors.grey,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  suffixIcon: controller.searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 16),
                          onPressed: () {
                            controller.searchController.clear();
                            controller.onSearchChanged('');
                          },
                        )
                      : null,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
