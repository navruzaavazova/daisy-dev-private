/// Окно, за которое считается весь экран отчётов.
///
/// Отдельный от общего [PeriodEnum] тип: тому известны только `week`/`month`,
/// он живёт в common_base и используется другими модулями — расширять его
/// ради `overall` на одном экране дороже, чем завести локальный enum.
///
/// Имена совпадают со значениями query-параметра `period`, поэтому в запрос
/// уходит просто `.name`.
enum ReportPeriod {
  weekly,
  monthly,
  overall;

  /// Порядок сегментов переключателя на экране: `[Overall, Weekly, Monthly]`.
  ///
  /// Всё, что вне диапазона, схлопывается в `overall` — это и стартовый
  /// сегмент, так что неизвестный индекс не роняет экран.
  static ReportPeriod fromSegmentIndex(int index) => switch (index) {
        1 => ReportPeriod.weekly,
        2 => ReportPeriod.monthly,
        _ => ReportPeriod.overall,
      };

  int get segmentIndex => switch (this) {
        ReportPeriod.overall => 0,
        ReportPeriod.weekly => 1,
        ReportPeriod.monthly => 2,
      };
}
