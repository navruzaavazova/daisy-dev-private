String formatDuration(int seconds, {bool short = false}) {
  final duration = Duration(seconds: seconds);

  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  final secs = duration.inSeconds.remainder(60);

  if (short) {
    final h = hours.toString().padLeft(2, '0');
    final m = minutes.toString().padLeft(2, '0');
    final s = secs.toString().padLeft(2, '0');
    return '$h:$m:$s';
  } else {
    final parts = <String>[];
    if (hours > 0)
      parts.add('$hours ${_plural(hours, 'hour', 'hour', 'hours')}');
    if (minutes > 0)
      parts.add('$minutes ${_plural(minutes, 'minute', 'minute', 'minutes')}');
    if (secs > 0 || parts.isEmpty)
      parts.add('$secs ${_plural(secs, 'second', 'second', 'seconds')}');
    return parts.join(' ');
  }
}

String _plural(int number, String one, String few, String many) {
  final n = number % 100;
  if (n >= 11 && n <= 14) return many;
  switch (n % 10) {
    case 1:
      return one;
    case 2:
    case 3:
    case 4:
      return few;
    default:
      return many;
  }
}
