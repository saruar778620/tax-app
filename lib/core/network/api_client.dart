import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/api_endpoints.dart';
import '../services/storage_service.dart';
import 'api_exceptions.dart';
import 'api_logger_interceptor.dart';
import 'api_response_model.dart';
import 'auth_interceptor.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient({required StorageService storage}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          if (ApiEndpoints.baseUrl.contains('ngrok-free.dev'))
            'ngrok-skip-browser-warning': 'true',
        },
      ),
    );
    if (kDebugMode) {
      _dio.interceptors.add(ApiLoggerInterceptor());
    }
    _dio.interceptors.add(AuthInterceptor(storage: storage, dio: _dio));
  }

  Future<ApiResponse> get(
    String path, {
    Map<String, dynamic>? queryParams,
  }) async {
    return _request(() => _dio.get(path, queryParameters: queryParams));
  }

  Future<ApiResponse> post(
    String path, {
    dynamic body,
    Map<String, dynamic>? queryParams,
  }) async {
    return _request(
      () => _dio.post(path, data: body, queryParameters: queryParams),
    );
  }

  Future<ApiResponse> patch(String path, {dynamic body}) async {
    return _request(() => _dio.patch(path, data: body));
  }

  Future<ApiResponse> put(String path, {dynamic body}) async {
    return _request(() => _dio.put(path, data: body));
  }

  Future<ApiResponse> delete(String path, {dynamic body}) async {
    return _request(() => _dio.delete(path, data: body));
  }

  Future<Uint8List> getBytes(String url) async {
    try {
      final response = await _dio.get<List<int>>(
        url,
        options: Options(responseType: ResponseType.bytes),
      );
      final bytes = response.data;
      if (bytes == null || bytes.isEmpty) {
        throw const ApiException(message: 'The PDF file is empty.');
      }
      return Uint8List.fromList(bytes);
    } on DioException catch (error) {
      throw ApiException.fromDioError(error);
    }
  }

  Future<ApiResponse> upload(
    String path, {
    required FormData formData,
    String method = 'POST',
  }) async {
    final options = Options(
      contentType: Headers.multipartFormDataContentType,
    );
    return _request(() {
      switch (method.toUpperCase()) {
        case 'PUT':
          return _dio.put(path, data: formData, options: options);
        case 'PATCH':
          return _dio.patch(path, data: formData, options: options);
        default:
          return _dio.post(path, data: formData, options: options);
      }
    });
  }

  Future<ApiResponse> _request(
    Future<Response> Function() call,
  ) async {
    try {
      final response = await call();
      if (response.data is Map<String, dynamic>) {
        return ApiResponse.fromJson(response.data as Map<String, dynamic>);
      }
      return ApiResponse(success: true, message: '', data: response.data);
    } on DioException catch (error) {
      throw ApiException.fromDioError(error);
    }
  }
}
