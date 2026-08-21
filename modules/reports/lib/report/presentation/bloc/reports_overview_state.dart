part of 'reports_overview_bloc.dart';

@freezed
abstract class ReportsOverviewState with _$ReportsOverviewState {
  const factory ReportsOverviewState({
    @Default(Statuses.initial) final Statuses status,
    @Default(ReportPeriod.overall) final ReportPeriod period,
    final ReportsOverviewModel? report,
    final Failure? error,
  }) = _ReportsOverviewState;

  const ReportsOverviewState._();

  /// Первый заход: показывать поверх вёрстки нечего, кроме плейсхолдеров.
  bool get isInitialLoad => status.isLoading && report == null;

  /// Ошибка, под которой уже лежат данные прошлого успешного запроса — их можно
  /// оставить на экране и предложить ретрай.
  bool get hasStaleData => status.isError && report != null;
}
