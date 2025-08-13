part of 'log_out_bloc.dart';

@freezed
abstract class LogOutState with _$LogOutState {
  const factory LogOutState({
    @Default(Statuses.initial) Statuses status,
    Failure? error,
  }) = _LogOutState;
  const LogOutState._();
}
