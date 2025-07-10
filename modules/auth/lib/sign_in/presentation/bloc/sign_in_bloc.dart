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
    required GetGoogleTokenIdUseCase getGoogleTokenIdUseCase,
    required GoogleAuthUseCase googleAuthUseCase,
  })  : _signInUseCase = signInUseCase,
        _getGoogleTokenIdUseCase = getGoogleTokenIdUseCase,
        _googleAuthUseCase = googleAuthUseCase,
        super(SignInState()) {
    on<SetSignInEvent>(_signIn);
    on<GetGoogleTokenIdEvent>(_getGoogleTokenId);
    on<SetGoogleAuthEvent>(_googleAuth);
  }

  final SignInUseCase _signInUseCase;
  final GetGoogleTokenIdUseCase _getGoogleTokenIdUseCase;
  final GoogleAuthUseCase _googleAuthUseCase;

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

  Future<void> _googleAuth(
      SetGoogleAuthEvent event, Emitter<SignInState> emit) async {
    emit(
      state.copyWith(
        googleSignInStatus: Statuses.loading,
      ),
    );

    final result = await _googleAuthUseCase(
      GoogleAuthUseCaseParams(
        idToken: event.idToken,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          googleSignInStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          googleSignInStatus: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _getGoogleTokenId(
      GetGoogleTokenIdEvent event, Emitter<SignInState> emit) async {
    emit(
      state.copyWith(
        googleSignInStatus: Statuses.loading,
      ),
    );
    final result = await _getGoogleTokenIdUseCase(NoParams());

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          googleIdTokenStatus: Statuses.error,
        ),
      ),
      onSuccess: (idToken) {
        if (idToken == null) {
          emit(state.copyWith(
            googleIdTokenStatus: Statuses.error,
            error: CustomFailure(title: 'ID Token не получен'),
          ));
          return;
        }

        emit(state.copyWith(googleIdTokenStatus: Statuses.success));
        add(SetGoogleAuthEvent(idToken: idToken));
      },
    );
  }
}
