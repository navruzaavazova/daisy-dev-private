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

    result.fold(
      onFailure: (f) {
        if (f is ServerFailure &&
            (f.statusCode == 400 || f.statusCode == 401)) {
          _tokensStorage.clear();
        }
        emit(
          state.copyWith(
            status: Statuses.error,
            details: f is ServerFailure ? f.errorDto?.detail : null,
            error: f,
          ),
        );
      },
      onSuccess: (s) => emit(
        state.copyWith(
          status: Statuses.success,
          token: s
        ),

      ),
    );
  }
}
