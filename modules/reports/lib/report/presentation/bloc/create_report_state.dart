part of 'create_report_bloc.dart';

@freezed
abstract class CreateReportState with _$CreateReportState {
  const factory CreateReportState({
    @Default(Statuses.initial) final Statuses status,
    final List<ReportModel>? reports,
    final Failure? error,
  }) = _CreateReportState;

  const CreateReportState._();
}
