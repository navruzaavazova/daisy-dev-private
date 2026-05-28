import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'verify_code_event.dart';
part 'verify_code_state.dart';
part 'verify_code_bloc.freezed.dart';

class VerifyCodeBloc extends BaseBloc<VerifyCodeEvent, VerifyCodeState> {
  VerifyCodeBloc({
    required VerifyOtpUseCase verifyOtpUseCase,
    required ResendOtpUseCase resendOtpUseCase,
    required SignInUseCase signInUseCase,
  })  : _verifyOtpUseCase = verifyOtpUseCase,
        _resendOtpUseCase = resendOtpUseCase,
        _signInUseCase = signInUseCase,
        super(const VerifyCodeState()) {
    on<SetVerifyCodeEvent>(_onSetVerifyCodeEvent);
    on<ResendCodeEvent>(_onResendCodeEvent);
    on<SetAutoSignInCredentialsEvent>(_onSetAutoSignInCredentials);
  }

  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResendOtpUseCase _resendOtpUseCase;
  final SignInUseCase _signInUseCase;

  String? _pendingEmail;
  String? _pendingPassword;
  Future<void> _onSetVerifyCodeEvent(
      SetVerifyCodeEvent event, Emitter<VerifyCodeState> emit) async {
    emit(
      state.copyWith(
        verifyCodeStatus: Statuses.loading,
      ),
    );
    final result = await _verifyOtpUseCase.call(
      VerifyOtpUseCaseParams(
        email: event.email,
        otp: event.otp,
      ),
    );
    await result.fold(onFailure: (l) async {
      emit(
        state.copyWith(
          verifyCodeStatus: Statuses.error,
          error: l,
          errorMessage: l.message,
        ),
      );
    }, onSuccess: (r) async {
      emit(
        state.copyWith(
          verifyCodeStatus: Statuses.success,
          otpValid: r,
        ),
      );

      if (r == true &&
          _pendingEmail != null &&
          _pendingPassword != null) {
        emit(state.copyWith(autoSignInStatus: Statuses.loading));

        final signInResult = await _signInUseCase(
          SignInUseCaseParams(
            email: _pendingEmail!,
            password: _pendingPassword!,
          ),
        );

        signInResult.fold(
          onFailure: (f) => emit(
            state.copyWith(
              autoSignInStatus: Statuses.error,
              errorMessage: f.message,
            ),
          ),
          onSuccess: (_) => emit(
            state.copyWith(autoSignInStatus: Statuses.success),
          ),
        );
      }
    });
  }

  void _onSetAutoSignInCredentials(
    SetAutoSignInCredentialsEvent event,
    Emitter<VerifyCodeState> emit,
  ) {
    _pendingEmail = event.email;
    _pendingPassword = event.password;
  }

  Future<void> _onResendCodeEvent(
      ResendCodeEvent event, Emitter<VerifyCodeState> emit) async {
    emit(
      state.copyWith(
        resendCodeStatus: Statuses.loading,
      ),
    );
    final result = await _resendOtpUseCase(
      ResendOtpUseCaseParams(
        email: event.email,
      ),
    );
    result.fold(onFailure: (l) {
      emit(
        state.copyWith(
          resendCodeStatus: Statuses.error,
          error: l,
          errorMessage: l.message,
        ),
      );
    }, onSuccess: (r) {
      emit(
        state.copyWith(
          resendCodeStatus: Statuses.success,
        ),
      );
    });
  }
}
