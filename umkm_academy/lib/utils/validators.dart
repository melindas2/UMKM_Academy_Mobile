// validators.dart
class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName perlu diisi';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().length < 3) {
      return 'Name must be at least 3 characters';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.length < 8) {
      return 'Nomot handphone minimal 8 digit';
    }
    return null;
  }

  static String? validateNib(String? value) {
    if (value == null || value.length < 13) {
      return 'NIB minimal 13 digit';
    }
    return null;
  }
}
