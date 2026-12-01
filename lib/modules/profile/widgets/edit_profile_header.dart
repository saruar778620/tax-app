import 'dart:io';

import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';

class EditProfileHeader extends StatelessWidget {
  const EditProfileHeader({
    super.key,
    required this.fullName,
    required this.email,
    required this.avatarUrl,
    required this.onAvatarPressed,
    required this.isPickingAvatar,
    this.localAvatarPath,
  });

  final String fullName;
  final String email;
  final String avatarUrl;
  final String? localAvatarPath;
  final VoidCallback onAvatarPressed;
  final bool isPickingAvatar;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _avatar(),
        const SizedBox(height: 12),
        Text(
          fullName,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          email,
          style: const TextStyle(fontSize: 12.5, color: AppColors.grey),
        ),
      ],
    );
  }

  Widget _avatar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipOval(
          child: _image(
            localAvatarPath ?? avatarUrl,
            width: 76,
            height: 76,
          ),
        ),
        Positioned(
          right: -2,
          bottom: -2,
          child: InkWell(
            onTap: isPickingAvatar ? null : onAvatarPressed,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Color(0x180A2540), blurRadius: 6)],
              ),
              alignment: Alignment.center,
              child: isPickingAvatar
                  ? const SizedBox(
                      width: 15,
                      height: 15,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(
                      Icons.camera_alt_outlined,
                      size: 15,
                      color: AppColors.cyan,
                    ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _image(String source, {required double width, required double height}) {
    if (source.startsWith('http')) {
      return Image.network(
        source,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _defaultImage(width, height),
      );
    }
    if (source.isNotEmpty) {
      return Image.file(
        File(source),
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _defaultImage(width, height),
      );
    }
    return _defaultImage(width, height);
  }

  Widget _defaultImage(double width, double height) => Image.asset(
        AppAssets.avatar,
        width: width,
        height: height,
        fit: BoxFit.cover,
      );
}
