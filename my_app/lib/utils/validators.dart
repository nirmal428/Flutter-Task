
class Validators {

  // Email Validation
  static String? email(String? value) {

    final email = value?.trim() ?? '';

    if (email.isEmpty) {
      return 'Email is required';
    }

    final pattern = RegExp(
      r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$',
    );

    if (!pattern.hasMatch(email)) {
      return 'Enter a valid email address';
    }

    return null;
  }

  // Password Validation
  static String? password(String? value) {

    final password = value ?? '';

    if (password.isEmpty) {
      return 'Password is required';
    }

    if (password.length < 8) {
      return 'Password must contain at least 8 characters';
    }

    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Add one uppercase letter';
    }

    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Add one lowercase letter';
    }

    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Add one number';
    }

    return null;
  }

  // Confirm Password Validation
static String? confirmPassword(
    String? value,
    String originalPassword,
) {
  if (value == null || value.isEmpty) {
    return 'Please confirm your password';
  }

  if (value != originalPassword) {
    return 'Passwords do not match';
  }

  return null;
}
}
