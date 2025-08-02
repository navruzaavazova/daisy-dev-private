part of 'log_out_bloc.dart';

@freezed
abstract class LogOutState with _$LogOutState {
  const factory LogOutState({
    Failure? error,
    @Default(Statuses.initial) Statuses status,
  }) = _LogOutState;
  const LogOutState._();
}
