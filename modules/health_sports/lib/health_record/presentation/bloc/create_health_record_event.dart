part of 'create_health_record_bloc.dart';

@immutable
abstract class CreateHealthRecordEvent {
  const CreateHealthRecordEvent();
}

class SetCreateHealthRecordEvent extends CreateHealthRecordEvent {
  final int activity;
  final String source;
  final double value;
  final String unit;
  final int user;

  const SetCreateHealthRecordEvent({
    required this.user,
    required this.activity,
    required this.source,
    required this.value,
    required this.unit,
  });
}
