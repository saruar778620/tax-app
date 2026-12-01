import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class ArticlesService {
  const ArticlesService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> getCategories() =>
      apiClient.get(ApiEndpoints.articleCategories);

  Future<ApiResponse> getArticles({
    int page = 1,
    int limit = 20,
    String? categoryId,
    String? search,
    bool? saved,
  }) {
    return apiClient.get(
      ApiEndpoints.articles,
      queryParams: {
        'page': page,
        'limit': limit,
        if (categoryId != null && categoryId.isNotEmpty) 'category': categoryId,
        if (search != null && search.isNotEmpty) 'search': search,
        if (saved == true) 'saved': 1,
      },
    );
  }

  Future<ApiResponse> getArticle(String id) =>
      apiClient.get(ApiEndpoints.article(id));

  Future<ApiResponse> toggleSaved(String id) =>
      apiClient.post(ApiEndpoints.saveArticle(id));
}
