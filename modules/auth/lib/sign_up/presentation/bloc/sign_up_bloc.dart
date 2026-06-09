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
        lastName: event.lastName,
        age: event.age,
        gender: event.gender,
        password: event.password,
        confirmPassword: event.confirmPassword,
      ),
    );
    result.fold(
      onFailure: (f) {
        final isNotActivated = f is ServerFailure &&
            f.statusCode == 403 &&
            (f.errorDto?.code == 'ACCOUNT_NOT_ACTIVATED' ||
                f.errorDto?.message
                        ?.toLowerCase()
                        .contains('account is not activated') ==
                    true ||
                f.message
                    .toLowerCase()
                    .contains('account is not activated'));

        if (isNotActivated) {
          emit(
            state.copyWith(
              signUpStatus: Statuses.error,
              shouldNavigateToVerify: true,
            ),
          );
        } else {
          emit(
            state.copyWith(
              signUpStatus: Statuses.error,
              error: f,
              errorMessage: f.message,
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
          shouldNavigateToVerify: false,
        ),
      );
}
