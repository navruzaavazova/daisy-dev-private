part of 'get_activities_bloc.dart';

@immutable
abstract class GetActivitiesEvent {
  const GetActivitiesEvent();
}

class FetchActivitiesEvent extends GetActivitiesEvent {
  const FetchActivitiesEvent();
}
