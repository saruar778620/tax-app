class VerificationCodeModel {
  const VerificationCodeModel({
    required this.email,
    this.isSending = false,
  });

  final String email;
  final bool isSending;

  bool get isValidEmail {
    final trimmed = email.trim();
    return trimmed.contains('@') && trimmed.contains('.');
  }

  VerificationCodeModel copyWith({
    String? email,
    bool? isSending,
  }) {
    return VerificationCodeModel(
      email: email ?? this.email,
      isSending: isSending ?? this.isSending,
    );
  }
}
