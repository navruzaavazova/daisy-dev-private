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
    required TokensStorage tokensStorage,
  })  : _verifyTokenUseCase = verifyTokenUseCase,
        _tokensStorage = tokensStorage,
        super(const VerifyTokenState()) {
    on<SetVerifyToken>(_onSetVerifyToken);
    on<ResetVerifyToken>((event, emit) {});
  }

  final VerifyTokenUseCase _verifyTokenUseCase;
  final TokensStorage _tokensStorage;

  Future<void> _onSetVerifyToken(
    SetVerifyToken event,
    Emitter<VerifyTokenState> emit,
  ) async {
    emit(state.copyWith(status: Statuses.loading));
    final result = await _verifyTokenUseCase(NoParams());

    Failure? failure;
    dynamic success;

    result.fold(
      onFailure: (f) => failure = f,
      onSuccess: (s) => success = s,
    );

    if (failure != null) {
      final f = failure!;
      final requiresSignIn = f is InvalidRefreshTokenFailure ||
          (f is ServerFailure && f.requiresReAuthentication);

      if (requiresSignIn) {
        await _tokensStorage.clear();
      }

      emit(
        state.copyWith(
          status: Statuses.error,
          details: f.message,
          error: requiresSignIn ? const InvalidRefreshTokenFailure() : f,
        ),
      );
    } else {
      emit(state.copyWith(status: Statuses.success, token: success));
    }
  }
}
