class AppValidators {
  AppValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static final RegExp _phoneRegex = RegExp(r'^\d{7,15}$');

  static const int minPasswordLength = 8;

  static String? validateRequired(String value, String fieldName) {
    if (value.trim().isEmpty) {
      return 'Please enter your $fieldName.';
    }
    return null;
  }

  static String? validateEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) {
      return 'Please enter your email address.';
    }
    if (!_emailRegex.hasMatch(trimmed)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  static String? validatePhone(String phone) {
    final trimmed = phone.trim();
    if (trimmed.isEmpty) {
      return 'Please enter your phone number.';
    }
    final digitsOnly = trimmed.replaceAll(RegExp(r'[\s-]'), '');
    if (!_phoneRegex.hasMatch(digitsOnly)) {
      return 'Please enter a valid phone number.';
    }
    return null;
  }

  static String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Please enter your password.';
    }
    if (password.length < minPasswordLength) {
      return 'Password must be at least $minPasswordLength characters.';
    }
    return null;
  }

  static String? validateConfirmPassword(
    String confirmPassword,
    String password,
  ) {
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password.';
    }
    if (confirmPassword != password) {
      return 'Passwords do not match.';
    }
    return null;
  }
}
