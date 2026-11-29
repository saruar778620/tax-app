import 'package:flutter/material.dart';

import '../constants/app_assets.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.width = 124,
    this.assetPath = AppAssets.logo,
  });

  final double width;
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return Image.asset(assetPath, width: width, fit: BoxFit.contain);
  }
}
