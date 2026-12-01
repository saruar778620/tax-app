import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/irs_forms_controller.dart';
import '../widgets/irs_form_card.dart';

class IrsFormsBrowseView extends StatelessWidget {
  const IrsFormsBrowseView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IrsFormsController>(
      builder: (controller) => Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
            ),
            SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: Get.back,
                        icon: const Icon(Icons.arrow_back, color: AppColors.ink),
                      ),
                      const Text(
                        'IRS Forms',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    onSubmitted: (value) => controller.fetchForms(
                      search: value.trim(),
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: 'Search by name or form number',
                      prefixIcon: const Icon(Icons.search, size: 18),
                      filled: true,
                      fillColor: AppColors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(999),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _categoryFilters(controller),
                  const SizedBox(height: 16),
                  if (controller.isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (controller.errorMessage != null)
                    _errorState(controller)
                  else if (controller.forms.isEmpty)
                    const Center(child: Text('No IRS forms found.'))
                  else
                    for (final form in controller.forms) ...[
                      IrsFormCard(
                        form: form,
                        isSaved: controller.isSaved(form),
                        onTap: () => controller.openDetails(form),
                      ),
                      const SizedBox(height: 10),
                    ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _categoryFilters(IrsFormsController controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final category in IrsFormsController.categories) ...[
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(_label(category)),
                selected: controller.selectedCategory == category,
                onSelected: (_) => controller.selectCategory(category),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _errorState(IrsFormsController controller) => Center(
        child: Column(
          children: [
            Text(controller.errorMessage!, textAlign: TextAlign.center),
            TextButton(
              onPressed: () => controller.fetchForms(),
              child: const Text('Retry'),
            ),
          ],
        ),
      );

  String _label(String category) =>
      category[0].toUpperCase() + category.substring(1);
}
