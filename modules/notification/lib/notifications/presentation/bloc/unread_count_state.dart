part of 'unread_count_bloc.dart';

@freezed
abstract class UnreadCountState with _$UnreadCountState {
  const factory UnreadCountState({
    @Default(Statuses.initial) Statuses status,
    @Default(0) int count,
    Failure? error,
  }) = _UnreadCountState;

  const UnreadCountState._();

  bool get hasUnread => count > 0;
}
