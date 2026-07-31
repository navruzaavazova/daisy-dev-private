import 'package:common_base/common_base.dart';

/// Параметр dashboard: локальная дата пользователя.
class RelaxationDashboardQueryModel {
  RelaxationDashboardQueryModel({DateTime? date}) : date = Formatter.yyMMDateFormat.format(date ?? DateTime.now());

  /// `YYYY-MM-DD`.
  final String date;
}
