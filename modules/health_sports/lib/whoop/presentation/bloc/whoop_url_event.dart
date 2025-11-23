part of 'whoop_url_bloc.dart';

@immutable
abstract class WhoopUrlEvent {
  const WhoopUrlEvent();
}

class SetWhoopUrlEvent extends WhoopUrlEvent {
  const SetWhoopUrlEvent();
}
