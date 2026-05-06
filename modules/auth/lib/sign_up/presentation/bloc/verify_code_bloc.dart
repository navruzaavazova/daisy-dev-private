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
  })  : _verifyOtpUseCase = verifyOtpUseCase,
        _resendOtpUseCase = resendOtpUseCase,
        super(const VerifyCodeState()) {
    on<SetVerifyCodeEvent>(_onSetVerifyCodeEvent);
    on<ResendCodeEvent>(_onResendCodeEvent);
  }

  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResendOtpUseCase _resendOtpUseCase;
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
    result.fold(onFailure: (l) {
      emit(
        state.copyWith(
          verifyCodeStatus: Statuses.error,
          error: l,
          errorMessage: l.message,
        ),
      );
    }, onSuccess: (r) {
      emit(
        state.copyWith(
          verifyCodeStatus: Statuses.success,
          otpValid: r,
        ),
      );
    });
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
