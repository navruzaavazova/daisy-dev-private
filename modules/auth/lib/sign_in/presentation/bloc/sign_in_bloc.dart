import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'sign_in_event.dart';
part 'sign_in_state.dart';
part 'sign_in_bloc.freezed.dart';

class SignInBloc extends BaseBloc<SignInEvent, SignInState> {
  SignInBloc({
    required SignInUseCase signInUseCase,
  })  : _signInUseCase = signInUseCase,
        super(SignInState()) {
    on<SetSignInEvent>(_signIn);
    on<SignInResetEvent>(_resetSignIn);
  }

  final SignInUseCase _signInUseCase;

  Future<void> _signIn(SetSignInEvent event, Emitter<SignInState> emit) async {
    emit(
      state.copyWith(
        signInStatus: Statuses.loading,
      ),
    );

    final result = await _signInUseCase(
      SignInUseCaseParams(
        email: event.email,
        password: event.password,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          nonFieldErrors:
              f is ServerFailure ? f.errorDto?.nonFieldErrors : null,
          email: f is ServerFailure ? f.errorDto?.email : null,
          password: f is ServerFailure ? f.errorDto?.password : null,
          signInStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          signInStatus: Statuses.success,
        ),
      ),
    );
  }

  void _resetSignIn(SignInResetEvent event, Emitter<SignInState> emit) => emit(
        state.copyWith(
          signInStatus: Statuses.initial,
        ),
      );
}
