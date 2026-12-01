import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/profile_controller.dart';

class ProfileSummaryCard extends StatelessWidget {
  const ProfileSummaryCard({super.key});

  Widget _profileImage(String source) {
    if (source.startsWith('http')) {
      return Image.network(
        source,
        width: 48,
        height: 48,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _defaultImage(),
      );
    }
    if (source.isNotEmpty) {
      return Image.file(
        File(source),
        width: 48,
        height: 48,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _defaultImage(),
      );
    }
    return _defaultImage();
  }

  Widget _defaultImage() => Image.asset(
        AppAssets.avatar,
        width: 48,
        height: 48,
        fit: BoxFit.cover,
      );

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      builder: (controller) {
        final profile = controller.profile;
        return InkWell(
          onTap: () => Get.toNamed(AppRoutes.editProfile),
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                ClipOval(
                  child: _profileImage(controller.profile?.avatarUrl ?? ''),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile?.fullName ??
                            (controller.isLoading ? 'Loading profile...' : 'Profile'),
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        profile?.email ?? '',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.grey, size: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}
