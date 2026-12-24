/// Each validator returns an error message, or null when the value is fine.

String? validateName(String value) => value.trim().isEmpty ? 'Please enter your name' : null;

String? validateEmail(String value) {
  final email = value.trim();
  if (email.isEmpty) return 'Please enter your email';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) return 'Please enter a valid email';
  return null;
}

String? validatePassword(String value) {
  if (value.isEmpty) return 'Please enter a password';
  if (value.length < 6) return 'Password must be at least 6 characters';
  return null;
}

String? validateConfirm(String password, String confirm) =>
    password == confirm ? null : 'Passwords do not match';
