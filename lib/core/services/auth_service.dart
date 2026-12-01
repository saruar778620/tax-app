import 'package:get/get.dart';

import '../network/api_client.dart';
import '../network/api_response_model.dart';
import '../constants/api_endpoints.dart';
import 'auth_token_manager.dart';
import 'storage_service.dart';

class AuthService extends GetxController {
  final ApiClient _apiClient;
  final StorageService _storage;
  late final AuthTokenManager _tokenManager =
      AuthTokenManager(storage: _storage);

  Map<String, dynamic>? currentUser;

  AuthService({
    required this._apiClient,
    required this._storage,
  });

  Future<bool> get isLoggedIn => _storage.hasToken();

  Future<ApiResponse> register({
    required String fullName,
    required String email,
    required String phoneCode,
    required String phone,
    required String password,
  }) async {
    return _apiClient.post(ApiEndpoints.register, body: {
      'fullName': fullName,
      'email': email,
      'phoneCode': phoneCode,
      'phone': phone,
      'password': password,
    });
  }

  Future<ApiResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post(ApiEndpoints.login, body: {
      'email': email,
      'password': password,
    });

    await _saveTokensFromResponse(response);
    return response;
  }

  Future<ApiResponse> verifyEmail({
    required String email,
    required String otp,
  }) async {
    final response = await _apiClient.post(ApiEndpoints.verifyEmail, body: {
      'email': email,
      'otp': otp,
    });

    await _saveTokensFromResponse(response);
    return response;
  }

  Future<ApiResponse> resendOtp({
    required String email,
    required String purpose,
  }) async {
    return _apiClient.post(ApiEndpoints.resendOtp, body: {
      'email': email,
      'purpose': purpose,
    });
  }

  Future<ApiResponse> forgotPassword({required String email}) async {
    return _apiClient.post(ApiEndpoints.forgotPassword, body: {
      'email': email,
    });
  }

  Future<ApiResponse> verifyResetOtp({
    required String email,
    required String otp,
  }) async {
    return _apiClient.post(ApiEndpoints.verifyResetOtp, body: {
      'email': email,
      'otp': otp,
    });
  }

  Future<ApiResponse> resetPassword({
    required String resetToken,
    required String password,
  }) async {
    final response = await _apiClient.post(ApiEndpoints.resetPassword, body: {
      'resetToken': resetToken,
      'password': password,
    });
    if (response.success) {
      currentUser = null;
      await _storage.clearTokens();
    }
    return response;
  }

  Future<ApiResponse> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final response = await _apiClient.post(
      ApiEndpoints.changePassword,
      body: {
        'currentPassword': currentPassword,
        'newPassword': newPassword,
      },
    );

    await _saveTokensFromResponse(response);
    return response;
  }

  Future<void> logout() async {
    try {
      await _apiClient.post(ApiEndpoints.logout);
    } catch (_) {
    } finally {
      currentUser = null;
      await _storage.clearTokens();
    }
  }

  Future<void> _saveTokensFromResponse(ApiResponse response) async {
    final user = await _tokenManager.saveSession(response);
    if (user != null) currentUser = user;
  }
}
