/// A delivery address.
class Address {
  const Address({this.id, required this.name, required this.line, required this.label, this.isDefault = false});

  final int? id; // null until saved in the database
  final String name;
  final String line;
  final String label; // Home / Work / Other
  final bool isDefault;
}

/// A saved payment card. Only the last 4 digits are kept, never the full number or CVV.
class SavedCard {
  const SavedCard({
    this.id,
    required this.holder,
    required this.brand,
    required this.last4,
    required this.expMonth,
    required this.expYear,
    this.isDefault = false,
  });

  final int? id;
  final String holder;
  final String brand; // Visa / Mastercard / Amex / Card
  final String last4;
  final int expMonth;
  final int expYear; // four digits, e.g. 2027
  final bool isDefault;

  String get title => '$brand ending in $last4';
  String get expiryShort => '${_two(expMonth)}/${_two(expYear % 100)}';
  String get expiry => 'Expires $expiryShort';
  String get maskedNumber => '••••  ••••  ••••  $last4';
}

String _two(int number) => number.toString().padLeft(2, '0');
