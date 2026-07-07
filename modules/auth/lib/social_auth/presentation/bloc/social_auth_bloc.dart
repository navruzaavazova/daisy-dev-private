import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'social_auth_event.dart';
part 'social_auth_state.dart';
part 'social_auth_bloc.freezed.dart';

class SocialAuthBloc extends BaseBloc<SocialAuthEvent, SocialAuthState> {
  SocialAuthBloc({
    required GetGoogleTokenIdUseCase getGoogleTokenIdUseCase,
    required GoogleAuthUseCase googleAuthUseCase,
    required AppleAuthUseCase appleAuthUseCase,
    required GetAppleDataUseCase getAppleData,
  })  : _getGoogleTokenIdUseCase = getGoogleTokenIdUseCase,
        _googleAuthUseCase = googleAuthUseCase,
        _appleAuthUseCase = appleAuthUseCase,
        _getAppleData = getAppleData,
        super(SocialAuthState()) {
    on<GetGoogleTokenIdEvent>(_getGoogleTokenId);
    on<SetGoogleAuthEvent>(_googleAuth);
    on<SetAppleAuthEvent>(_appleAuth);
    on<GetAppleDataEvent>(_appleData);
  }

  final GetGoogleTokenIdUseCase _getGoogleTokenIdUseCase;
  final GoogleAuthUseCase _googleAuthUseCase;
  final AppleAuthUseCase _appleAuthUseCase;
  final GetAppleDataUseCase _getAppleData;

  Future<void> _googleAuth(
      SetGoogleAuthEvent event, Emitter<SocialAuthState> emit) async {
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
      GetGoogleTokenIdEvent event, Emitter<SocialAuthState> emit) async {
    emit(
      state.copyWith(
        googleIdTokenStatus: Statuses.loading,
      ),
    );
    final result = await _getGoogleTokenIdUseCase(
      NoParams(),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          googleIdTokenStatus: Statuses.error,
        ),
      ),
      onSuccess: (idToken) {
        if (idToken == null) {
          emit(
            state.copyWith(
              googleIdTokenStatus: Statuses.error,
              error: const CustomFailure(
                title: 'Sign-in failed. Please try again.',
              ),
            ),
          );
          return;
        }
        emit(
          state.copyWith(
            googleIdTokenStatus: Statuses.success,
          ),
        );
        add(
          SetGoogleAuthEvent(
            idToken: idToken,
          ),
        );
      },
    );
  }

  Future<void> _appleAuth(
      SetAppleAuthEvent event, Emitter<SocialAuthState> emit) async {
    emit(
      state.copyWith(
        appleStatus: Statuses.loading,
      ),
    );

    final result = await _appleAuthUseCase(
      AppleAuthUseCaseParams(
        idToken: event.result.idToken,
        firstName: event.result.name,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          appleStatus: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          appleStatus: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _appleData(
      GetAppleDataEvent event, Emitter<SocialAuthState> emit) async {
    emit(
      state.copyWith(
        appleDataStatus: Statuses.loading,
      ),
    );
    final result = await _getAppleData(
      NoParams(),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          appleDataStatus: Statuses.error,
        ),
      ),
      onSuccess: (result) {
        if (result == null) {
          emit(
            state.copyWith(
              appleDataStatus: Statuses.error,
              error: const CustomFailure(
                title: 'Sign-in failed. Please try again.',
              ),
            ),
          );
          return;
        }

        emit(
          state.copyWith(
            appleDataStatus: Statuses.success,
          ),
        );
        add(
          SetAppleAuthEvent(
            result: AppleSignInResult(
              idToken: result.idToken,
              name: result.name,
            ),
          ),
        );
      },
    );
  }
}
