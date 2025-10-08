import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'verify_token_event.dart';
part 'verify_token_state.dart';
part 'verify_token_bloc.freezed.dart';

class VerifyTokenBloc extends BaseBloc<VerifyTokenEvent, VerifyTokenState> {
  VerifyTokenBloc({
    required VerifyTokenUseCase verifyTokenUseCase,
  })  : _verifyTokenUseCase = verifyTokenUseCase,
        super(const VerifyTokenState()){
    on<SetVerifyToken>(_onSetVerifyToken);
        }

  final VerifyTokenUseCase _verifyTokenUseCase;

  Future<void> _onSetVerifyToken(
    SetVerifyToken event,
    Emitter<VerifyTokenState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading));
    final result = await _verifyTokenUseCase(NoParams());

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          status: Statuses.error,
          details: f is ServerFailure ? f.errorDto?.detail : null,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
        ),
      ),
    );
  }
}
