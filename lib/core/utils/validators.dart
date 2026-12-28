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

String? validateAddressLine(String value) =>
    value.trim().length < 8 ? 'Please enter your full address (street, building, city)' : null;

String? validateHolder(String value) => value.trim().isEmpty ? 'Please enter the name on the card' : null;

/// Only the digits of what the user typed ("4242 4242..." becomes "4242...").
String cardDigits(String input) => input.replaceAll(RegExp(r'\D'), '');

String cardBrand(String digits) {
  if (digits.startsWith('4')) return 'Visa';
  if (digits.length >= 2) {
    final two = int.parse(digits.substring(0, 2));
    if (two >= 51 && two <= 55) return 'Mastercard';
    if (two == 34 || two == 37) return 'Amex';
  }
  if (digits.length >= 4) {
    final four = int.parse(digits.substring(0, 4));
    if (four >= 2221 && four <= 2720) return 'Mastercard';
  }
  return 'Card';
}

/// Luhn check: catches most typing mistakes in a card number.
bool _luhnValid(String digits) {
  var sum = 0;
  var doubleNext = false;
  for (var i = digits.length - 1; i >= 0; i--) {
    var digit = int.parse(digits[i]);
    if (doubleNext) {
      digit *= 2;
      if (digit > 9) digit -= 9;
    }
    sum += digit;
    doubleNext = !doubleNext;
  }
  return sum % 10 == 0;
}

String? validateCardNumber(String input) {
  final digits = cardDigits(input);
  if (digits.isEmpty) return 'Please enter the card number';
  if (digits.length < 13 || digits.length > 19 || !_luhnValid(digits)) return 'Please enter a valid card number';
  return null;
}

/// A card expiry date such as 09/27.
class Expiry {
  const Expiry(this.month, this.year);

  final int month; // 1 to 12
  final int year; // four digits, like 2027
}

/// "09/27" or "9/27" becomes month 9, year 2027. Returns null if it is not MM/YY.
Expiry? parseExpiry(String input) {
  final match = RegExp(r'^\s*(\d{1,2})\s*/\s*(\d{2})\s*$').firstMatch(input);
  if (match == null) return null;
  final month = int.parse(match[1]!);
  if (month < 1 || month > 12) return null;
  return Expiry(month, 2000 + int.parse(match[2]!));
}

String? validateExpiry(String input, [DateTime? now]) {
  final parsed = parseExpiry(input);
  if (parsed == null) return 'Enter the expiry as MM/YY';
  final today = now ?? DateTime.now();
  // A card works until the end of its expiry month.
  if (parsed.year < today.year || (parsed.year == today.year && parsed.month < today.month)) return 'This card has expired';
  return null;
}
