import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';
part 'sign_up_bloc.freezed.dart';

class SignUpBloc extends BaseBloc<SignUpEvent, SignUpState> {
  SignUpBloc({required SignUpUseCase signUpUseCase})
      : _signUpUseCase = signUpUseCase,
        super(SignUpState()) {
    on<SetSignUpEvent>(_signUp);
  }
  final SignUpUseCase _signUpUseCase;

  Future<void> _signUp(SetSignUpEvent event, Emitter<SignUpState> emit) async {
    emit(
      state.copyWith(
        signUpStatus: Statuses.loading,
      ),
    );

    final result = await _signUpUseCase(
      SignUpUseCaseParams(
        firstName: event.firstName,
        email: event.email,
        password: event.password,
        confirmPassword: event.confirmPassword,
      ),
    );
    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          signUpStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          signUpStatus: Statuses.success,
        ),
      ),
    );
  }
}
