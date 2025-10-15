part of 'get_interactions_bloc.dart';

@immutable
abstract class GetInteractionsEvent {
  const GetInteractionsEvent();
}

class FetchInteractionsEvent extends GetInteractionsEvent {
  const FetchInteractionsEvent({
    this.createdAtFrom,
    this.createdAtTo,
    this.interactionType,
    this.ordering,
    this.pageSize,
    this.page,
    this.status,
  });
    final DateTime? createdAtFrom;
  final DateTime? createdAtTo;
  final String? interactionType;
  final String? ordering;
  final int? page;
  final int? pageSize;
  final String? status;
}
