import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Единственное место, где собирается запрос истории сессий отдыха.
abstract final class RelaxationSessionsQuery {
  static const int pageSize = 20;

  /// Сначала самые свежие сессии.
  static const String ordering = '-start_time';

  static FetchRelaxationSessionsEvent event({
    RelaxationFilter filter = RelaxationFilter.all,
    int page = 1,
  }) {
    return FetchRelaxationSessionsEvent(
      kind: filter.kind,
      page: page,
      pageSize: pageSize,
      ordering: ordering,
    );
  }
}
