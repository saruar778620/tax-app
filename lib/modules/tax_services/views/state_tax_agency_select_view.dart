import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/tax_services_controller.dart';
import '../models/tax_services_models.dart';
import '../widgets/tax_services_widgets.dart';

class StateTaxAgencySelectView extends StatelessWidget {
  const StateTaxAgencySelectView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TaxServicesController>(
      builder: (controller) {
        final q = controller.stateSearchQuery.trim().toLowerCase();
        final featured = q.isEmpty
            ? controller.featuredStates
            : controller.featuredStates
                .where((s) => s.name.toLowerCase().contains(q))
                .toList();
        final others = q.isEmpty
            ? controller.allStateNames
            : controller.allStateNames
                .where((s) => s.toLowerCase().contains(q))
                .toList();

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
                      const TaxServiceHeader(title: 'State Tax Agency'),
                      const SizedBox(height: 18),
                      const Text(
                        'Find your state agency',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.ink),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Choose your state to see its tax agency, phone number and website.',
                        style: TextStyle(fontSize: 12.5, height: 1.4, color: AppColors.grey),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        onChanged: controller.updateStateSearch,
                        style: const TextStyle(fontSize: 14, color: AppColors.ink),
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: 'Search state...',
                          hintStyle: const TextStyle(fontSize: 13.5, color: AppColors.grey),
                          prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.grey),
                          filled: true,
                          fillColor: AppColors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999),
                            borderSide: const BorderSide(color: AppColors.cyan, width: 1.5),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999),
                            borderSide: const BorderSide(color: AppColors.cyan, width: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (featured.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                          child: Column(
                            children: [
                              for (int i = 0; i < featured.length; i++) ...[
                                _featuredRow(featured[i], i == 0, () => controller.openStateDetails(featured[i])),
                                if (i < featured.length - 1) const Divider(height: 1, color: AppColors.border),
                              ],
                            ],
                          ),
                        ),
                      const SizedBox(height: 18),
                      const Text(
                        'ALL STATES',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2, color: AppColors.grey),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                        child: Column(
                          children: [
                            for (int i = 0; i < others.length; i++) ...[
                              InkWell(
                                onTap: () => controller.openStateDetails(controller.featuredStates.first),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  child: Row(
                                    children: [
                                      Expanded(child: Text(others[i], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.ink))),
                                      const Icon(Icons.chevron_right, size: 18, color: AppColors.grey),
                                    ],
                                  ),
                                ),
                              ),
                              if (i < others.length - 1) const Divider(height: 1, color: AppColors.border),
                            ],
                          ],
                        ),
                      ),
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

  Widget _featuredRow(StateAgencyModel state, bool selected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: selected ? AppColors.cyan : const Color(0xFFE6F8FC),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  state.abbr,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: selected ? AppColors.white : AppColors.cyan,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(state.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.ink)),
            ),
            Icon(
              selected ? Icons.check_circle : Icons.chevron_right,
              size: 20,
              color: selected ? AppColors.cyan : AppColors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
