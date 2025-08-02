import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'splash_event.dart';
part 'splash_state.dart';
part 'splash_bloc.freezed.dart';

class SplashBloc extends BaseBloc<SplashEvent, SplashState> {
  SplashBloc({required ReadTokenUseCase readTokenUseCase})
      : _readTokenUseCase = readTokenUseCase,
        super(SplashState()) {
    on<SetSplashEvent>(_hasToken);
  }

  final ReadTokenUseCase _readTokenUseCase;

  Future<void> _hasToken(
      SetSplashEvent event, Emitter<SplashState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    await Future.delayed(
      Duration(
        seconds: 3,
      ),
    );
    final result = await _readTokenUseCase(
      NoParams(),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(error: f, status: Statuses.error),
      ),
      onSuccess: (token) {
        emit(state.copyWith(
          status: Statuses.success,
          readToken: token,
        ));
      },
    );
  }
}
