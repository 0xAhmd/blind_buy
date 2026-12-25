// Small date helpers (no intl package needed).

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// "Dec 25, 2026"
String formatDate(DateTime date) => '${_months[date.month - 1]} ${date.day}, ${date.year}';

/// "1:05 PM"
String formatTime(DateTime date) {
  final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
  final minute = date.minute.toString().padLeft(2, '0');
  return '$hour:$minute ${date.hour < 12 ? 'AM' : 'PM'}';
}

/// "Today at 1:05 PM", or "Dec 24, 2026 at 1:05 PM" for other days.
String formatDateTime(DateTime date, DateTime now) {
  final sameDay = date.year == now.year && date.month == now.month && date.day == now.day;
  return '${sameDay ? 'Today' : formatDate(date)} at ${formatTime(date)}';
}
