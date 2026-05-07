// validators.dart
class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is perlu diisi';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  static String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Kata sandi harus diisi';
  }

  if (value.length < 8) {
    return 'Kata sandi harus minimal 8 karakter';
  }

  if (!RegExp(r'\d').hasMatch(value)) {
    return 'Kata sandi harus mengandung minimal 1 angka';
  }

  return null;
}

static String? validateEmailOrPhone(String? value) {
  if (value == null || value.isEmpty) {
    return 'Email atau nomor telepom wajib diisi';
  }

  final emailRegex = RegExp(
    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
  );

  final phoneRegex = RegExp(
    r'^[0-9]{10,15}$',
  );

  if (!emailRegex.hasMatch(value) &&
      !phoneRegex.hasMatch(value)) {
    return 'Masukkan email atau nomor HP yang valid';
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
      return 'Name harus minimal 3 characters';
    }
    return null;
  }

  static String? validatePhone(String? value) {
  if (value == null || value.isEmpty) {
    return 'Nomor HP wajib diisi';
  }

  // Must start with 08
  if (!value.startsWith('08')) {
    return 'Nomor HP harus diawali dengan 08';
  }

  // Only numbers
  if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
    return 'Nomor HP hanya boleh angka';
  }

  // Length check
  if (value.length < 10 || value.length > 15) {
    return 'Nomor HP tidak valid';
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