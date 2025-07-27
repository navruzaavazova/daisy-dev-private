import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'forgot_password_event.dart';
part 'forgot_password_state.dart';
part 'forgot_password_bloc.freezed.dart';

class ForgotPasswordBloc
    extends BaseBloc<ForgotPasswordEvent, ForgotPasswordState> {
  ForgotPasswordBloc({
    required SendOtpUseCase sendOtpUseCase,
  })  : _sendOtpUseCase = sendOtpUseCase,
        super(ForgotPasswordState()) {
    on<SetSentOtpEvent>(_sendOtp);
    on<ResetEmailEvent>(_resetEmail);
  }

  final SendOtpUseCase _sendOtpUseCase;

  Future<void> _sendOtp(
      SetSentOtpEvent event, Emitter<ForgotPasswordState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );

    final result = await _sendOtpUseCase(
      SendOtpUseCaseParams(
        email: event.email,
      ),
    );

    result.fold(
      onFailure: (f) {
        emit(
          state.copyWith(
            emailError: f is ServerFailure ? f.errorDto?.email : null,
            error: f,
            status: Statuses.error,
          ),
        );
      },
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
        ),
      ),
    );
  }

  void _resetEmail(ResetEmailEvent event, Emitter<ForgotPasswordState> emit) =>
      emit(
        state.copyWith(
          status: Statuses.initial,
        ),
      );
}
