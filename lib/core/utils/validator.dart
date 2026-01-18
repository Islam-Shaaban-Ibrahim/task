class Validator {
  static String? isValidEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';

    final isValid = RegExp(
      r'^.+@[a-zA-Z]+\.{1}[a-zA-Z]+(\.{0,1}[a-zA-Z]+)$',
    ).hasMatch(value);

    return isValid ? null : 'Enter a valid email';
  }

  static String? isValidPassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    final isValid = value.trim().length >= 8;

    return isValid ? null : 'Password must be at least 8 characters';
  }

  static String? confirmPassword(String? value, String? password) {
    if (value == null || value.isEmpty) return 'confirm password is required';
    final isValid = value.trim() == password?.trim();

    return isValid ? null : 'Password not match';
  }

  static String? isValidName(String? value) {
    if (value == null || value.isEmpty) return 'Name is required';
    return value.trim().length >= 3
        ? null
        : 'Name must be at least 3 characters';
  }

  static String? isValidField(String? value) {
    if (value == null || value.isEmpty) return 'Field is required';
    return null;
  }
}
