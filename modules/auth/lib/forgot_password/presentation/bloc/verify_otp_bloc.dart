import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'verify_otp_event.dart';
part 'verify_otp_state.dart';
part 'verify_otp_bloc.freezed.dart';

class VerifyOtpBloc extends BaseBloc<VerifyOtpEvent, VerifyOtpState> {
  VerifyOtpBloc({
    required VerifyResetOtpUseCase verifyResetOtpUseCase,
  })  : _verifyResetOtpUseCase = verifyResetOtpUseCase,
        super(VerifyOtpState()) {
    on<SetVerifyOtpEvent>(_verifyOtp);
    on<SetOtpCompletedEvent>(_otpCompleted);
    on<ResetVerifyOtpEvent>(_resetOtp);
  }

  final VerifyResetOtpUseCase _verifyResetOtpUseCase;

  Future<void> _verifyOtp(
      SetVerifyOtpEvent event, Emitter<VerifyOtpState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _verifyResetOtpUseCase(
      VerifyResetOtpUseCaseParams(
        email: event.email,
        otpCode: state.otpValue ?? '',
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          errorDetail: f.message,
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) {
        emit(
          state.copyWith(
            status: Statuses.success,
            otpValid: s,
          ),
        );
      },
    );
  }

  void _otpCompleted(SetOtpCompletedEvent event, Emitter<VerifyOtpState> emit) {
    emit(
      state.copyWith(
        otpValue: event.otpValue,
      ),
    );
  }

  void _resetOtp(ResetVerifyOtpEvent event, Emitter<VerifyOtpState> emit) =>
      emit(
        state.copyWith(
          status: Statuses.initial,
        ),
      );
}
