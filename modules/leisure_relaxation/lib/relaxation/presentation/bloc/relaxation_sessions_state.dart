part of 'relaxation_sessions_bloc.dart';

@freezed
abstract class RelaxationSessionsState with _$RelaxationSessionsState {
  const factory RelaxationSessionsState({
    @Default(Statuses.initial) Statuses status,
    RelaxationSessionsListModel? sessions,

    /// Фильтр, с которым сделан последний запрос первой страницы.
    RelaxationKind? kind,
    Failure? error,
  }) = _RelaxationSessionsState;

  const RelaxationSessionsState._();

  List<RelaxationSessionModel> get results => sessions?.results ?? const <RelaxationSessionModel>[];

  bool get hasNext => sessions?.hasNext ?? false;
}
