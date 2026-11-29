import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/articles_controller.dart';
import '../widgets/article_list_card.dart';

class ArticlesView extends StatelessWidget {
  const ArticlesView({super.key, this.savedOnly = false});

  final bool savedOnly;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ArticlesController>(
      builder: (controller) {
        final items = controller.filtered(savedOnly: savedOnly);
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppAssets.homepageBg, fit: BoxFit.cover),
              ),
              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () => Get.back(),
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: const BoxDecoration(
                                color: AppColors.white,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.arrow_back, size: 18, color: AppColors.ink),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Text(
                            savedOnly ? 'Saved Articles' : 'Articles',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                      child: TextField(
                        onChanged: controller.updateSearch,
                        style: const TextStyle(fontSize: 13.5, color: AppColors.ink),
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: 'Search',
                          hintStyle: const TextStyle(fontSize: 13.5, color: AppColors.grey),
                          prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.grey),
                          filled: true,
                          fillColor: AppColors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(999),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          for (int i = 0; i < controller.categories.length; i++) ...[
                            GestureDetector(
                              onTap: () => controller.selectCategory(i),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: i == controller.selectedCategoryIndex
                                      ? AppColors.primary
                                      : AppColors.white,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  controller.categories[i],
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: i == controller.selectedCategoryIndex
                                        ? AppColors.white
                                        : AppColors.ink,
                                  ),
                                ),
                              ),
                            ),
                            if (i < controller.categories.length - 1) const SizedBox(width: 8),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (_, index) {
                          final item = items[index];
                          return ArticleListCard(
                            article: item,
                            onTap: () => controller.openDetails(item),
                            onBookmarkTap: () => controller.toggleBookmark(item),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
