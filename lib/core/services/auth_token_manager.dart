import '../network/api_exceptions.dart';
import '../network/api_response_model.dart';
import 'storage_service.dart';

class AuthTokenManager {
  const AuthTokenManager({required this._storage});

  final StorageService _storage;

  Future<Map<String, dynamic>?> saveSession(ApiResponse response) async {
    if (!response.success) return null;
    final data = response.data;
    if (data is! Map<String, dynamic>) {
      throw const ApiException(message: 'The server did not return session tokens.');
    }

    final accessToken = data['accessToken'];
    final refreshToken = data['refreshToken'];
    if (accessToken is! String ||
        accessToken.isEmpty ||
        refreshToken is! String ||
        refreshToken.isEmpty) {
      throw const ApiException(message: 'The server did not return valid session tokens.');
    }

    await _storage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
    final user = data['user'];
    return user is Map<String, dynamic> ? user : null;
  }
}
