import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class DocumentsService {
  const DocumentsService({required this.apiClient});

  final ApiClient apiClient;

  Future<ApiResponse> getCategories() =>
      apiClient.get(ApiEndpoints.documentCategories);

  Future<ApiResponse> getDocuments({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
  }) {
    return apiClient.get(
      ApiEndpoints.documents,
      queryParams: {
        'page': page,
        'limit': limit,
        if (category != null && category.isNotEmpty) 'category': category,
        if (search != null && search.isNotEmpty) 'search': search,
      },
    );
  }

  Future<ApiResponse> uploadDocument({
    required Uint8List bytes,
    required String filename,
    required String category,
  }) {
    return apiClient.upload(
      ApiEndpoints.documents,
      formData: FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: filename),
        'category': category,
      }),
    );
  }

  Future<ApiResponse> getDocument(String id) =>
      apiClient.get(ApiEndpoints.document(id));

  Future<ApiResponse> updateDocument(
    String id, {
    String? name,
    String? category,
  }) {
    return apiClient.patch(
      ApiEndpoints.document(id),
      body: {
        if (name != null && name.isNotEmpty) 'name': name,
        if (category != null && category.isNotEmpty) 'category': category,
      },
    );
  }

  Future<ApiResponse> replaceFile({
    required String id,
    required Uint8List bytes,
    required String filename,
    bool asCopy = false,
  }) {
    return apiClient.upload(
      ApiEndpoints.documentFile(id),
      method: 'PUT',
      formData: FormData.fromMap({
        'file': MultipartFile.fromBytes(bytes, filename: filename),
        'asCopy': asCopy.toString(),
      }),
    );
  }

  Future<ApiResponse> getFileUrl(String id) =>
      apiClient.get(ApiEndpoints.documentUrl(id));

  Future<Uint8List> downloadFile(String url) =>
      apiClient.getBytes(url);

  Future<ApiResponse> deleteDocument(String id) =>
      apiClient.delete(ApiEndpoints.document(id));
}
