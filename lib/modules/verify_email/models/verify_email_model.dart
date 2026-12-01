class VerifyEmailModel {
  const VerifyEmailModel({
    required this.email,
    this.otpCode = '',
    this.remainingSeconds = 34,
    this.isVerifying = false,
    this.isResending = false,
  });

  final String email;
  final String otpCode;
  final int remainingSeconds;
  final bool isVerifying;
  final bool isResending;

  bool get isCodeComplete => otpCode.length == 6;
  bool get canResend => remainingSeconds <= 0;

  String get formattedTimer {
    final minutes = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  VerifyEmailModel copyWith({
    String? email,
    String? otpCode,
    int? remainingSeconds,
    bool? isVerifying,
    bool? isResending,
  }) {
    return VerifyEmailModel(
      email: email ?? this.email,
      otpCode: otpCode ?? this.otpCode,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      isVerifying: isVerifying ?? this.isVerifying,
      isResending: isResending ?? this.isResending,
    );
  }
}
