part of 'notifications_bloc.dart';

@freezed
abstract class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    @Default(Statuses.initial) Statuses status,
    @Default(false) bool isLoadingMore,
    NotificationsPageModel? page,
    NotificationCategory? category,
    int? limit,
    String? tz,
    Failure? error,
  }) = _NotificationsState;

  const NotificationsState._();

  List<NotificationGroupModel> get groups => page?.groups ?? const [];

  int get unreadCount => page?.unreadCount ?? 0;

  bool get hasMore => page?.hasMore ?? false;

  bool get isEmpty => groups.every((group) => group.items.isEmpty);
}
