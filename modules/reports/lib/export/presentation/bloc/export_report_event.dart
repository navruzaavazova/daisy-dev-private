part of 'export_report_bloc.dart';

@immutable
sealed class ExportReportEvent {
  const ExportReportEvent();
}

class ExportReportRequestedEvent extends ExportReportEvent {
  const ExportReportRequestedEvent({
    required this.params,
  });

  final ExportReportParams params;
}
