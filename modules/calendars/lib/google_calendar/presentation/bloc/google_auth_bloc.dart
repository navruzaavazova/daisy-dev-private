import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'google_auth_event.dart';
part 'google_auth_state.dart';
part 'google_auth_bloc.freezed.dart';

class GoogleAuthBloc extends BaseBloc<GoogleAuthEvent, GoogleAuthState> {
  GoogleAuthBloc(
      {required IsGoogleCalendarAuthorizedUseCase authorizedUseCase,
      required SendAuthCodeUseCase sendAuthCodeUseCase})
      : _authorizedUseCase = authorizedUseCase,
        _sendAuthCodeUseCase = sendAuthCodeUseCase,
        super(GoogleAuthState()) {
    on<CheckGoogleAuthStatus>(_onCheckStatus);
    on<CompleteGoogleAuth>(_onSendCode);
  }

  final IsGoogleCalendarAuthorizedUseCase _authorizedUseCase;
  final SendAuthCodeUseCase _sendAuthCodeUseCase;

  Future<void> _onCheckStatus(
      CheckGoogleAuthStatus event, Emitter<GoogleAuthState> emit) async {
    final result = await _authorizedUseCase(NoParams());

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          isAuthorized: s,
        ),
      ),
    );
  }

  Future<void> _onSendCode(
      CompleteGoogleAuth event, Emitter<GoogleAuthState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _sendAuthCodeUseCase(GoogleSendAuthCodeUseCaseParams(
      code: event.authCode,
    ));

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          // Without this the status stays `loading` and the screen spins
          // forever; error lets the screen show the retry state + a message.
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
          isAuthorized: true,
        ),
      ),
    );
  }
}
