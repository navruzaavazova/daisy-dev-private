part of 'get_activities_bloc.dart';

@freezed
abstract class GetActivitiesState with _$GetActivitiesState {
  const factory GetActivitiesState({
    @Default(Statuses.initial) Statuses status,
    ActivityListModel? activities,
    Failure? error,
  }) = _GetActivitiesState;
  const GetActivitiesState._();
}
