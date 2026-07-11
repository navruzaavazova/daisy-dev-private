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
    required LocalStorage localStorage,
  })  : _verifyOtpUseCase = verifyOtpUseCase,
        _resendOtpUseCase = resendOtpUseCase,
        _signInUseCase = signInUseCase,
        _localStorage = localStorage,
        super(const VerifyCodeState()) {
    on<SetVerifyCodeEvent>(_onSetVerifyCodeEvent);
    on<ResendCodeEvent>(_onResendCodeEvent);
    on<SetAutoSignInCredentialsEvent>(_onSetAutoSignInCredentials);
  }

  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResendOtpUseCase _resendOtpUseCase;
  final SignInUseCase _signInUseCase;
  final LocalStorage _localStorage;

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

        Failure? signInFailure;
        signInResult.fold(
          onFailure: (f) => signInFailure = f,
          onSuccess: (_) {},
        );

        if (signInFailure != null) {
          emit(state.copyWith(
            autoSignInStatus: Statuses.error,
            errorMessage: signInFailure!.message,
          ));
        } else {
          await _localStorage.setBool(
            LocalStorageKey.isHealthNewUser,
            true,
          );
          // The only moment the app knows an account is genuinely new. The home
          // summary greets them differently until they have something to
          // summarise, and it cannot infer this later without mislabelling
          // every established user who simply upgraded.
          await _localStorage.setBool(
            LocalStorageKey.homeSummaryFirstRunPending,
            true,
          );
          emit(state.copyWith(autoSignInStatus: Statuses.success));
        }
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
