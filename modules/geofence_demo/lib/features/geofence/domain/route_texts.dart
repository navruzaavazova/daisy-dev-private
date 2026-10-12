// Texts shared by the background callback (data) and the UI. They live in
// domain on purpose: both layers need them.

/// Minutes are rounded: 0 → «меньше чем за минуту», < 60 → «за 23 мин»,
/// otherwise «за 1 ч» / «за 1 ч 5 мин».
String formatRouteDuration(Duration d) {
  final minutes = (d.inSeconds / 60).round();
  if (minutes <= 0) return 'меньше чем за минуту';
  if (minutes < 60) return 'за $minutes мин';
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  return rest == 0 ? 'за $hours ч' : 'за $hours ч $rest мин';
}

/// «Маршрут «Дом → Работа» пройден за 23 мин»; without a name
/// «Маршрут пройден за 23 мин».
String routeCompletedTitle(String? routeName, Duration d) {
  final duration = formatRouteDuration(d);
  return routeName == null ? 'Маршрут пройден $duration' : 'Маршрут «$routeName» пройден $duration';
}

/// Russian plural of «раз»: 3 → «3 раза», 5 → «5 раз», 11 → «11 раз»,
/// 22 → «22 раза», 112 → «112 раз».
String timesText(int n) {
  final mod10 = n % 10;
  final mod100 = n % 100;
  final few = mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14);
  return few ? '$n раза' : '$n раз';
}
