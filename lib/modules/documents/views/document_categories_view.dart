import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controllers/documents_controller.dart';
import '../models/document_category_model.dart';

class DocumentCategoriesView extends StatelessWidget {
  const DocumentCategoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
          ),
          SafeArea(
            child: GetBuilder<DocumentsController>(
              builder: (controller) => ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: Get.back,
                        icon: const Icon(Icons.arrow_back, color: AppColors.ink),
                      ),
                      const Text(
                        'Documents',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _chip('My Documents', true, () {}),
                      const SizedBox(width: 10),
                      _chip(
                        'IRS Forms',
                        false,
                        () => Get.toNamed(AppRoutes.irsFormsBrowse),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    onSubmitted: (value) =>
                        controller.fetchDocuments(search: value.trim()),
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: 'Search your documents...',
                      prefixIcon: const Icon(Icons.search, size: 18),
                      filled: true,
                      fillColor: AppColors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(999),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (controller.isCategoriesLoading)
                    const Center(child: CircularProgressIndicator())
                  else if (controller.categoriesError != null)
                    _errorState(controller)
                  else if (controller.categories.isEmpty)
                    const Center(child: Text('No document categories found.'))
                  else
                    for (final category in controller.categories) ...[
                      _categoryCard(category, controller),
                      const SizedBox(height: 10),
                    ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _errorState(DocumentsController controller) => Center(
        child: Column(
          children: [
            Text(controller.categoriesError!, textAlign: TextAlign.center),
            TextButton(
              onPressed: controller.fetchCategories,
              child: const Text('Retry'),
            ),
          ],
        ),
      );

  Widget _categoryCard(
    DocumentCategoryModel category,
    DocumentsController controller,
  ) {
    return InkWell(
      onTap: () {
        controller.selectCategory(category.key);
        Get.toNamed(AppRoutes.categoryPdfs, arguments: category);
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Image.asset(AppAssets.folder3dIcon, width: 38, height: 38),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    category.description,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              category.count.toString(),
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColors.cyan,
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.cyan),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: active ? AppColors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }
}
