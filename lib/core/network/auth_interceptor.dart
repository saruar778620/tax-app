import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';
import '../services/storage_service.dart';

class AuthInterceptor extends Interceptor {
  final StorageService _storage;
  final Dio _dio;
  Future<bool>? _refreshRequest;

  AuthInterceptor({required this._storage, required this._dio});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = _isPublicAuthPath(options.path)
        ? null
        : await _storage.getAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final request = err.requestOptions;
    if (err.response?.statusCode != 401 ||
        _isPublicAuthPath(request.path) ||
        request.extra['retriedAfterRefresh'] == true) {
      return handler.next(err);
    }

    final refreshRequest = _refreshRequest ??= _tryRefreshToken();
    final refreshed = await refreshRequest;
    if (identical(_refreshRequest, refreshRequest)) {
      _refreshRequest = null;
    }
    if (!refreshed) {
      await _storage.clearTokens();
      return handler.next(err);
    }

    try {
      final token = await _storage.getAccessToken();
      request
        ..extra['retriedAfterRefresh'] = true
        ..headers['Authorization'] = 'Bearer $token';
      return handler.resolve(await _dio.fetch(request));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  bool _isPublicAuthPath(String path) {
    return <String>[
      ApiEndpoints.register,
      ApiEndpoints.login,
      ApiEndpoints.verifyEmail,
      ApiEndpoints.resendOtp,
      ApiEndpoints.refreshToken,
      ApiEndpoints.forgotPassword,
      ApiEndpoints.verifyResetOtp,
      ApiEndpoints.resetPassword,
    ].contains(path);
  }

  Future<bool> _tryRefreshToken() async {
    try {
      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) return false;

      final response = await Dio(
        BaseOptions(
          baseUrl: ApiEndpoints.baseUrl,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            if (ApiEndpoints.baseUrl.contains('ngrok-free.dev'))
              'ngrok-skip-browser-warning': 'true',
          },
        ),
      ).post(
        ApiEndpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );
      final body = response.data;
      if (body is! Map<String, dynamic> || body['success'] != true) {
        return false;
      }
      final data = body['data'];
      if (data is! Map<String, dynamic>) return false;
      final accessToken = data['accessToken'] as String?;
      final nextRefreshToken = data['refreshToken'] as String?;
      if (accessToken == null || accessToken.isEmpty) return false;

      await _storage.saveAccessToken(accessToken);
      if (nextRefreshToken != null && nextRefreshToken.isNotEmpty) {
        await _storage.saveRefreshToken(nextRefreshToken);
      }
      return true;
    } catch (_) {
      return false;
    }
  }
}
