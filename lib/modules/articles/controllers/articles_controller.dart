import 'package:get/get.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../routes/app_routes.dart';
import '../models/article_model.dart';
import '../services/articles_service.dart';

class ArticlesController extends GetxController {
  ArticlesController({this._service});

  final ArticlesService? _service;
  ArticlesService get service => _service ?? Get.find<ArticlesService>();

  int selectedCategoryIndex = 0;
  String searchQuery = '';
  bool isLoading = false;
  bool isCategoriesLoading = false;
  String? errorMessage;
  List<ArticleCategory> articleCategories = [];
  List<ArticleModel> articles = [];
  ArticleModel? activeArticle;

  List<String> get categories => [
        'All',
        ...articleCategories.map((category) => category.name),
      ];

  List<ArticleModel> filtered({bool savedOnly = false}) {
    return savedOnly
        ? articles.where((article) => article.isSaved).toList()
        : articles;
  }

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchArticles();
  }

  Future<void> fetchCategories() async {
    isCategoriesLoading = true;
    update();
    try {
      final response = await service.getCategories();
      articleCategories = _readList(response.data)
          .whereType<Map>()
          .map((item) => ArticleCategory.fromJson(Map<String, dynamic>.from(item)))
          .where((item) => item.id.isNotEmpty)
          .toList();
    } catch (_) {
      articleCategories = [];
    } finally {
      isCategoriesLoading = false;
      update();
    }
  }

  Future<void> fetchArticles({bool savedOnly = false}) async {
    isLoading = true;
    errorMessage = null;
    update();
    try {
      final response = await service.getArticles(
        categoryId: _selectedCategoryId,
        search: searchQuery,
        saved: savedOnly,
      );
      articles = _readList(response.data)
          .whereType<Map>()
          .map(
            (item) => ArticleModel.fromJson(
              Map<String, dynamic>.from(item),
              fallbackImageAsset: AppAssets.articleThumb,
            ),
          )
          .where((item) => item.id.isNotEmpty)
          .toList();
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> fetchArticleDetails(String id) async {
    try {
      final response = await service.getArticle(id);
      if (response.data is Map) {
        activeArticle = ArticleModel.fromJson(
          Map<String, dynamic>.from(response.data as Map),
          fallbackImageAsset: AppAssets.articleThumb,
        );
        _replaceArticle(activeArticle!);
        update();
      }
    } catch (error) {
      AppSnackbar.showError(title: 'Article', message: error.toString());
    }
  }

  Future<void> selectCategory(int index) async {
    selectedCategoryIndex = index;
    await fetchArticles();
  }

  Future<void> updateSearch(String value) async {
    searchQuery = value;
    await fetchArticles();
  }

  Future<void> toggleBookmark(ArticleModel article) async {
    try {
      final response = await service.toggleSaved(article.id);
      final isSaved = response.data is Map
          ? (response.data as Map)['isSaved'] == true
          : !article.isSaved;
      final updated = article.copyWith(isSaved: isSaved);
      _replaceArticle(updated);
      if (activeArticle?.id == updated.id) activeArticle = updated;
      update();
      AppSnackbar.showSuccess(
        title: isSaved ? 'Saved' : 'Removed',
        message: isSaved
            ? 'Article saved to bookmarks.'
            : 'Removed from saved articles.',
      );
    } catch (error) {
      AppSnackbar.showError(title: 'Article', message: error.toString());
    }
  }

  Future<void> openDetails(ArticleModel article) async {
    activeArticle = article;
    await fetchArticleDetails(article.id);
    Get.toNamed(AppRoutes.articleDetails);
  }

  String? get _selectedCategoryId {
    if (selectedCategoryIndex == 0) return null;
    return articleCategories[selectedCategoryIndex - 1].id;
  }

  List<dynamic> _readList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      final items = data['items'] ?? data['articles'] ?? data['categories'];
      if (items is List) return items;
    }
    return [];
  }

  void _replaceArticle(ArticleModel article) {
    final index = articles.indexWhere((item) => item.id == article.id);
    if (index != -1) articles[index] = article;
  }
}
