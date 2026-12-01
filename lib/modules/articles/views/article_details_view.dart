import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_snackbar.dart';
import '../controllers/articles_controller.dart';
import '../models/article_model.dart';

class ArticleDetailsView extends StatelessWidget {
  const ArticleDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ArticlesController>();
    final article = controller.activeArticle ??
        (Get.arguments is ArticleModel
            ? Get.arguments as ArticleModel
            : null);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 270,
                  width: double.infinity,
                  child: Image.asset(AppAssets.articleHero, fit: BoxFit.cover),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.black.withValues(alpha: 0.7),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 44,
                  left: 16,
                  right: 16,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _heroIcon(Icons.chevron_left, () => Get.back()),
                      Row(
                        children: [
                          _heroIcon(
                            article?.isSaved == true
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                            article == null
                                ? () {}
                                : () => controller.toggleBookmark(article),
                          ),
                          const SizedBox(width: 10),
                          _heroIcon(Icons.share_outlined, () => AppSnackbar.showSuccess(title: 'Share', message: 'Sharing article link...')),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 24,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(color: AppColors.cyan, borderRadius: BorderRadius.circular(999)),
                        child: Text(
                          article?.category.toUpperCase() ?? 'ARTICLE',
                          style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.white),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        article?.title ?? 'Article',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, height: 1.15, color: AppColors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article?.title ?? 'Article',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, height: 1.2, color: AppColors.ink),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    article?.content.isNotEmpty == true
                        ? article!.content
                        : 'Article content is not available.',
                    style: const TextStyle(fontSize: 13.5, height: 1.55, color: AppColors.grey),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'What is Income Tax?',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.ink),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Income tax is a direct tax levied on the income of individuals, businesses, and organizations. It helps fund public services and infrastructure while ensuring fair tax planning and deductions.',
                    style: TextStyle(fontSize: 13.5, height: 1.55, color: AppColors.grey),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => AppSnackbar.showSuccess(title: 'Article', message: 'Full article loaded.'),
                    child: const Text(
                      'Read More',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heroIcon(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.35), shape: BoxShape.circle),
        child: Icon(icon, size: 18, color: AppColors.white),
      ),
    );
  }
}
