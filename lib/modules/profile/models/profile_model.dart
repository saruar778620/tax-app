String _stringValue(dynamic value) => value is String ? value : '';

class ProfileModel {
  const ProfileModel({
    required this.fullName,
    required this.email,
    required this.phoneCode,
    required this.phone,
    this.avatarUrl = '',
  });

  final String fullName;
  final String email;
  final String phoneCode;
  final String phone;
  final String avatarUrl;

  factory ProfileModel.fromResponse(dynamic responseData) {
    if (responseData is! Map<String, dynamic>) {
      throw const FormatException('Profile response is not an object.');
    }
    final profileData =
        responseData['user'] ?? responseData['profile'] ?? responseData['data'];
    final data = profileData is Map<String, dynamic>
        ? profileData
        : responseData;
    return ProfileModel.fromJson(data);
  }

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      fullName: _stringValue(json['fullName']),
      email: _stringValue(json['email']),
      phoneCode: _stringValue(json['phoneCode']),
      phone: _stringValue(json['phone']),
      avatarUrl: _stringValue(json['avatarUrl'] ?? json['avatar']),
    );
  }

  static ProfileModel? tryFromResponse(dynamic data) {
    if (data is! Map<String, dynamic>) return null;
    final nested = data['user'] ?? data['profile'] ?? data['data'];
    final map = nested is Map<String, dynamic> ? nested : data;
    if (!map.keys.any((key) => [
      'fullName', 'email', 'phoneCode', 'phone', 'avatarUrl', 'avatar',
    ].contains(key))) {
      return null;
    }
    return ProfileModel.fromJson(map);
  }

  ProfileModel copyWith({
    String? fullName,
    String? email,
    String? phoneCode,
    String? phone,
    String? avatarUrl,
  }) {
    return ProfileModel(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneCode: phoneCode ?? this.phoneCode,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
