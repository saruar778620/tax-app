import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';

class OnboardingPhotoCollage extends StatelessWidget {
  const OnboardingPhotoCollage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 310,
      height: 210,
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 6,
            top: 22,
            child: Transform.rotate(
              angle: -0.09,
              child: _photo(AppAssets.onboardingPhotoLeft, 112, 156),
            ),
          ),
          Positioned(
            right: 6,
            top: 22,
            child: Transform.rotate(
              angle: 0.09,
              child: _photo(AppAssets.onboardingPhotoRight, 112, 156),
            ),
          ),
          Positioned(
            top: 6,
            child: _photo(
              AppAssets.onboardingPhotoMain,
              146,
              194,
              borderWidth: 3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _photo(
    String asset,
    double width,
    double height, {
    double borderWidth = 2,
  }) {
    return Container(
      width: width,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.white, width: borderWidth),
        boxShadow: const [
          BoxShadow(
            color: Color(0x260A2540),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Image.asset(asset, fit: BoxFit.cover),
    );
  }
}
