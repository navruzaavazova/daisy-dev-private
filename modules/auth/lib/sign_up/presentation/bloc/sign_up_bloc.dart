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
    on<SignUpResetEvent>(_signUpReset);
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
      onFailure: (f) {
        if ( f is ServerFailure) {
          /// TODO: переделать!
          emit(
            state.copyWith(
              error: f,
              email: f.errorDto?.email,
              password: f.errorDto?.password,
              confirmPassword: f.errorDto?.confirmPassword,
              name: f.errorDto?.firstName,
              signUpStatus: Statuses.error,
            ),
          );
        }

      },
      onSuccess: (s) => emit(
        state.copyWith(
          signUpStatus: Statuses.success,
        ),
      ),
    );
  }

  void _signUpReset(SignUpResetEvent event, Emitter<SignUpState> emit) => emit(
        state.copyWith(
          signUpStatus: Statuses.initial,
        ),
      );
}
