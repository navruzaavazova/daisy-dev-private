import 'dart:ui';

import 'package:reports/reports.dart';

class ExportReportParams {
  const ExportReportParams({
    required this.report,
    required this.locale,
    required this.action,
    this.shareOrigin,
  });

  /// Ровно то, что сейчас на экране: экспорт не ходит в сеть второй раз и не
  /// может разойтись с цифрами, которые человек видел.
  final ReportsOverviewModel report;

  /// Подписи PDF берём из тех же arb, что и экран, — файл уходит другим людям,
  /// и язык в нём должен совпадать с интерфейсом.
  final L10n locale;

  final ExportAction action;

  /// Глобальный прямоугольник кнопки, от которой «вылетает» share sheet. На
  /// iPad без него поповер не знает, куда крепиться, и плагин падает.
  final Rect? shareOrigin;
}
