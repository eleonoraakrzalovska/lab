String _twoDigits(int n) => n.toString().padLeft(2, '0');

String formatDate(DateTime date) =>
    '${_twoDigits(date.day)}.${_twoDigits(date.month)}.${date.year}';

String formatTime(DateTime date) =>
    '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';

String formatDaysHours(Duration duration) {
  final d = duration.abs();
  return '${d.inDays} дена, ${d.inHours % 24} часа';
}
