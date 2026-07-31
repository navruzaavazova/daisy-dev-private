part of 'unread_count_bloc.dart';

@immutable
abstract class UnreadCountEvent {
  const UnreadCountEvent();
}

class FetchUnreadCountEvent extends UnreadCountEvent {
  const FetchUnreadCountEvent();
}
