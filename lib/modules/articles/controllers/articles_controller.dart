import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/article_model.dart';

class ArticlesController extends GetxController {
  int selectedCategoryIndex = 0;
  String searchQuery = '';

  final List<String> categories = const [
    'All',
    'Tax Basic',
    'Tax Planning',
    'Tax Deductions',
    'Tax Filing',
  ];

  List<ArticleModel> articles = [
    const ArticleModel(
      id: '1',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      tag: 'Tax Deductions',
      readTime: '7 min read',
      imageAsset: AppAssets.articleThumb,
      isSaved: true,
    ),
    const ArticleModel(
      id: '2',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      tag: 'Tax Deductions',
      readTime: '7 min read',
      imageAsset: AppAssets.articleThumb,
      isSaved: false,
    ),
    const ArticleModel(
      id: '3',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      tag: 'Tax Deductions',
      readTime: '7 min read',
      imageAsset: AppAssets.articleThumb,
      isSaved: true,
    ),
    const ArticleModel(
      id: '4',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      tag: 'Tax Deductions',
      readTime: '7 min read',
      imageAsset: AppAssets.articleThumb,
      isSaved: true,
    ),
    const ArticleModel(
      id: '5',
      category: 'Tax Basics',
      title: 'Top Tax Deductions\nYou Should Know',
      tag: 'Tax Deductions',
      readTime: '7 min read',
      imageAsset: AppAssets.articleThumb,
      isSaved: true,
    ),
  ];

  List<ArticleModel> filtered({bool savedOnly = false}) {
    var list = savedOnly
        ? articles.where((a) => a.isSaved).toList()
        : articles;

    final q = searchQuery.trim().toLowerCase();
    if (q.isNotEmpty) {
      list = list.where((a) => a.title.toLowerCase().contains(q)).toList();
    }
    return list;
  }

  void selectCategory(int index) {
    selectedCategoryIndex = index;
    update();
  }

  void updateSearch(String value) {
    searchQuery = value;
    update();
  }

  void toggleBookmark(ArticleModel article) {
    final idx = articles.indexWhere((e) => e.id == article.id);
    if (idx == -1) return;
    final nextSaved = !articles[idx].isSaved;
    articles[idx] = articles[idx].copyWith(isSaved: nextSaved);
    update();
    AppSnackbar.showSuccess(
      title: nextSaved ? 'Saved' : 'Removed',
      message: nextSaved ? 'Article saved to bookmarks.' : 'Removed from saved articles.',
    );
  }

  void openDetails(ArticleModel article) {
    Get.toNamed(AppRoutes.articleDetails, arguments: article);
  }
}
