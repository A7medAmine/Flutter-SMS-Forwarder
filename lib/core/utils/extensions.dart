extension DateTimeFormatting on DateTime {
  String get formattedDate {
    return '${year}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
  }

  String get formattedDateTime => '$formattedDate '
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

}

extension StringTruncation on String {
  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }
}
