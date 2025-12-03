class Fine {
  final String plate;
  final String violation;
  final String place;
  final DateTime dateTime;

  Fine({
    required this.plate,
    required this.violation,
    required this.place,
    required this.dateTime,
  });
}

bool isSameDate(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

String formatDateTime(DateTime dt) {
  final y = dt.year.toString().padLeft(4, '0');
  final m = dt.month.toString().padLeft(2, '0');
  final d = dt.day.toString().padLeft(2, '0');
  final h = dt.hour.toString().padLeft(2, '0');
  final min = dt.minute.toString().padLeft(2, '0');
  return '$y-$m-$d  $h:$min';
}
