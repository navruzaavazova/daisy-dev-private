import 'dart:async';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/foundation.dart';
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

  static const _readTokenTimeout = Duration(seconds: 5);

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

    try {
      final result = await Future.value(
        _readTokenUseCase(NoParams()),
      ).timeout(_readTokenTimeout);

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
    } catch (e, stackTrace) {
      // На Xiaomi MIUI / Android 15 нативный Keystore может бросить
      // PlatformException или подвиснуть при чтении ключа. Без этого catch
      // UseCase.convertError перебрасывает не-Failure исключение, emit не
      // происходит, и splash застревает в loading навсегда. Любой сбой/таймаут
      // трактуем как "не залогинен" → BlocListener уводит на start.
      debugPrint('SplashBloc._hasToken readToken failed: $e\n$stackTrace');
      emit(
        state.copyWith(
          error: const CustomFailure(title: 'Failed to read token'),
          status: Statuses.error,
        ),
      );
    }
  }
}
