part of 'get_activities_bloc.dart';

@immutable
abstract class GetActivitiesEvent {
  const GetActivitiesEvent();
}

class FetchActivitiesEvent extends GetActivitiesEvent {
  const FetchActivitiesEvent({
    this.categoryId,
    this.q,
    this.ordering,
    this.pageSize,
    this.page,
  });
  final int? categoryId;
  final String? q;
  final String? ordering;
  final int? pageSize;
  final int? page;
}
