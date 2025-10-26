part of 'get_health_records_bloc.dart';

@immutable
abstract class GetHealthRecordsEvent {
  const GetHealthRecordsEvent();

}

class FetchHealthRecordsEvent extends GetHealthRecordsEvent {
  const FetchHealthRecordsEvent({
    this.activityId,
  });
  final int? activityId;
}
