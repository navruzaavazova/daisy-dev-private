part of 'relaxation_sessions_bloc.dart';

@immutable
abstract class RelaxationSessionsEvent {
  const RelaxationSessionsEvent();
}

class FetchRelaxationSessionsEvent extends RelaxationSessionsEvent {
  const FetchRelaxationSessionsEvent({
    this.kind,
    this.page,
    this.pageSize,
    this.dateFrom,
    this.dateTo,
    this.search,
    this.ordering,
  });

  /// `null` — все типы отдыха.
  final RelaxationKind? kind;
  final int? page;
  final int? pageSize;
  final DateTime? dateFrom;
  final DateTime? dateTo;
  final String? search;
  final String? ordering;
}
