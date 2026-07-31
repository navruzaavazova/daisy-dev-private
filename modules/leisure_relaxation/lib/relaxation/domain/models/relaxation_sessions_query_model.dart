import 'package:common_base/common_base.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Параметры запроса списка сессий.
///
/// Даты форматируются здесь, чтобы наружу торчал обычный [DateTime].
class RelaxationSessionsQueryModel {
  RelaxationSessionsQueryModel({
    this.kind,
    this.page,
    this.pageSize,
    this.search,
    this.ordering,
    DateTime? dateFrom,
    DateTime? dateTo,
  })  : dateFrom = dateFrom == null ? null : Formatter.yyMMDateFormat.format(dateFrom),
        dateTo = dateTo == null ? null : Formatter.yyMMDateFormat.format(dateTo);

  final RelaxationKind? kind;
  final int? page;
  final int? pageSize;
  final String? search;
  final String? ordering;

  /// `YYYY-MM-DD`.
  final String? dateFrom;
  final String? dateTo;
}
