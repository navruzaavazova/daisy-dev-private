part of 'export_report_bloc.dart';

@freezed
abstract class ExportReportState with _$ExportReportState {
  const factory ExportReportState({
    @Default(Statuses.initial) final Statuses status,

    /// Итог последнего экспорта. `null`, пока экспорт идёт или упал.
    final ExportOutcome? outcome,
    final Failure? error,
  }) = _ExportReportState;
}
