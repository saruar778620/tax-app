import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../models/tax_services_models.dart';
import 'irs_office_map.dart';

class FullScreenIrsOfficeMapView extends StatelessWidget {
  const FullScreenIrsOfficeMapView({
    super.key,
    required this.offices,
    required this.onOfficeTap,
  });

  final List<IrsOfficeModel> offices;
  final ValueChanged<IrsOfficeModel> onOfficeTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.ink,
        title: const Text(
          'IRS Offices Map',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
      ),
      body: IrsOfficeMap(offices: offices, onOfficeTap: onOfficeTap),
    );
  }
}
