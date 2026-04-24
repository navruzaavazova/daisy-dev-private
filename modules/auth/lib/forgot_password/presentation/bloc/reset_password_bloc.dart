import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';
part 'reset_password_bloc.freezed.dart';

class ResetPasswordBloc
    extends BaseBloc<ResetPasswordEvent, ResetPasswordState> {
  ResetPasswordBloc({
    required ResetPasswordUseCase resetPasswordUseCase,
  })  : _resetPasswordUseCase = resetPasswordUseCase,
        super(ResetPasswordState()) {
    on<SetResetPasswordEvent>(_resetPassword);
    on<ResetSendEvent>(_resetSend);
  }
  final ResetPasswordUseCase _resetPasswordUseCase;

  Future<void> _resetPassword(
      SetResetPasswordEvent event, Emitter<ResetPasswordState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _resetPasswordUseCase(
      ResetPasswordUseCaseParams(
        email: event.email,
        otpCode: event.otpCode,
        newPassword: event.newPassword,
        confirmPassword: event.confirmPassword,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          nonFieldErrors:
              f is ServerFailure ? f.errorDto?.nonFieldErrors : null,
          newPassword: f is ServerFailure ? f.errorDto?.newPassword : null,
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
        ),
      ),
    );
  }

  void _resetSend(ResetSendEvent event, Emitter<ResetPasswordState> emit) =>
      emit(
        state.copyWith(status: Statuses.initial),
      );
}
