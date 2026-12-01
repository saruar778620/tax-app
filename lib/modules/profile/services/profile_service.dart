import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_response_model.dart';

class ProfileService {
  const ProfileService({required this._apiClient});

  final ApiClient _apiClient;

  Future<ApiResponse> getProfile() {
    return _apiClient.get(ApiEndpoints.me);
  }

  Future<ApiResponse> updateProfile({
    required String fullName,
    required String phoneCode,
    required String phone,
    XFile? avatar,
  }) async {
    final formData = FormData.fromMap({
      'fullName': fullName,
      'phoneCode': phoneCode,
      'phone': phone,
      if (avatar != null)
        'avatar': await MultipartFile.fromFile(
          avatar.path,
          filename: avatar.name,
        ),
    });
    return _apiClient.upload(
      ApiEndpoints.me,
      formData: formData,
      method: 'PATCH',
    );
  }
}
