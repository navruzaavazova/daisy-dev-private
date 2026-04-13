part of 'create_report_bloc.dart';

@immutable
sealed class CreateReportEvent {
  const CreateReportEvent();
}

class SetCreateReportEvent extends CreateReportEvent {
  const SetCreateReportEvent({
    required this.period,
  });

  final PeriodEnum period;
}
 