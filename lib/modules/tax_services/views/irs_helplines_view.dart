import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/tax_services_controller.dart';
import '../models/irs_info_model.dart';
import '../widgets/tax_services_widgets.dart';

class IrsHelplinesView extends StatelessWidget {
  const IrsHelplinesView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaxServicesController>(
      builder: (controller) {
        final info = controller.irsInfo;
        final helplines = info?.helplines ?? const <IrsHelplineModel>[];
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const TaxServiceHeader(title: 'IRS Services'),
                      const SizedBox(height: 18),
                      _hero(info?.name ?? 'Internal Revenue Service'),
                      const SizedBox(height: 18),
                      if (controller.isLoadingIrsInfo && info == null)
                        const Center(child: CircularProgressIndicator())
                      else if (controller.irsInfoError != null && info == null)
                        _errorState(
                          controller.irsInfoError!,
                          controller.fetchIrsInfo,
                        )
                      else ...[
                        if (helplines.isEmpty && info != null)
                          _helplineCard([
                            IrsHelplineModel(
                              title: 'IRS Support',
                              phone: info.phone,
                              hours: info.hours,
                            ),
                          ], controller.callPhone)
                        else
                          _helplineCard(helplines, controller.callPhone),
                        const SizedBox(height: 20),
                        TaxServiceActionButtons(
                          primaryLabel: 'Call IRS',
                          primaryIcon: Icons.phone_outlined,
                          onPrimaryTap: () => controller.callPhone(
                            info?.phone ?? '',
                            title: 'IRS',
                          ),
                          secondaryLabel: 'Visit IRS.gov',
                          secondaryIcon: Icons.language,
                          onSecondaryTap: () => controller.openWebsite(
                            info?.website ?? 'www.irs.gov',
                            title: 'IRS Website',
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _hero(String name) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0C2340), Color(0xFF1570EF)],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Text(
        name,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
        ),
      ),
    );
  }

  Widget _helplineCard(
    List<IrsHelplineModel> helplines,
    Future<void> Function(String, {String title}) onCall,
  ) {
    if (helplines.isEmpty) {
      return const Text(
        'No IRS contact numbers are available.',
        style: TextStyle(color: AppColors.grey),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          for (int i = 0; i < helplines.length; i++) ...[
            InkWell(
              onTap: helplines[i].phone.isEmpty
                  ? null
                  : () => onCall(helplines[i].phone, title: helplines[i].title),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            helplines[i].title,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.grey,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            helplines[i].phone,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                          Text(
                            helplines[i].hours,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColors.lightGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (i < helplines.length - 1)
              const Divider(height: 1, color: AppColors.border),
          ],
        ],
      ),
    );
  }

  Widget _errorState(String message, VoidCallback onRetry) {
    return Center(
      child: Column(
        children: [
          Text(message, textAlign: TextAlign.center),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
