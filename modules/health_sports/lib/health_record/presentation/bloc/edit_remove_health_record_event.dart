part of 'edit_remove_health_record_bloc.dart';

@immutable
abstract class EditRemoveHealthRecordEvent {
  const EditRemoveHealthRecordEvent();
}

class EditHealthRecordEvent extends EditRemoveHealthRecordEvent {
  const EditHealthRecordEvent({
    required this.id,
    this.activity,
    this.source,
    this.value,
    this.unit,
  });
  final int id;
  final int? activity;
  final String? source;
  final double? value;
  final String? unit;
}

class RemoveHealthRecordEvent extends EditRemoveHealthRecordEvent {
  const RemoveHealthRecordEvent({required this.id});
  final int id;
}
