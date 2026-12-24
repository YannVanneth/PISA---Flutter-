class Validators {
  Validators._();

  static final RegExp _emailRegex =
      RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,}$');
  static final RegExp _digitsOnlyRegex = RegExp(r'^[0-9]+$');

  static String? email(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'Email cannot be empty';
    if (!_emailRegex.hasMatch(trimmed)) return 'Enter a valid email address';
    return null;
  }

  static String? name(String value, {String fieldName = 'Name'}) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return '$fieldName cannot be empty';
    if (_digitsOnlyRegex.hasMatch(trimmed)) {
      return '$fieldName cannot be numbers only';
    }
    if (trimmed.length < 2) {
      return '$fieldName must be at least 2 characters';
    }
    return null;
  }

  static String? password(String value, {int minLength = 6}) {
    if (value.isEmpty) return 'Password cannot be empty';
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  static String? confirmPassword(String value, String password) {
    if (value.isEmpty) return 'Please confirm your password';
    if (value != password) return 'Passwords do not match';
    return null;
  }
}
