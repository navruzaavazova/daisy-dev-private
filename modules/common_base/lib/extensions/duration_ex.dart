const int _maxPad = 2;

extension DurationEx on Duration {
  String printDurationMMss() {
    String twoDigits(int n) => n.toString().padLeft(_maxPad, '0');
    String twoDigitMinutes = twoDigits(inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(inSeconds.remainder(60));

    return '$twoDigitMinutes:$twoDigitSeconds';
  }
}
