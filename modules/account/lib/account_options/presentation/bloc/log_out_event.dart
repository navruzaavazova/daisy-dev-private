part of 'log_out_bloc.dart';

@immutable
abstract class LogOutEvent {
  const LogOutEvent();
}

class SetLogOutEvent extends LogOutEvent {
  const SetLogOutEvent();
}
