import 'dart:async';

import 'package:auth/auth.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockReadTokenUseCase extends Mock implements ReadTokenUseCase {}

void main() {
  late _MockReadTokenUseCase readTokenUseCase;

  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  setUp(() {
    readTokenUseCase = _MockReadTokenUseCase();
  });

  SplashBloc buildBloc() => SplashBloc(readTokenUseCase: readTokenUseCase);

  // Хендлер делает Future.delayed(3s) перед чтением токена + timeout(5s),
  // поэтому blocTest должен дождаться завершения асинхронных операций.
  const normalWait = Duration(seconds: 4);
  const timeoutWait = Duration(seconds: 9);

  group('SplashBloc', () {
    blocTest<SplashBloc, SplashState>(
      'token present -> loading, then success with readToken',
      setUp: () => when(() => readTokenUseCase(any())).thenAnswer(
        (_) async => const Result<Failure, String?>.success('token123'),
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const SetSplashEvent()),
      wait: normalWait,
      expect: () => [
        isA<SplashState>().having((s) => s.status, 'status', Statuses.loading),
        isA<SplashState>()
            .having((s) => s.status, 'status', Statuses.success)
            .having((s) => s.readToken, 'readToken', 'token123'),
      ],
    );

    blocTest<SplashBloc, SplashState>(
      'no token -> success with null readToken (screen routes to start)',
      setUp: () => when(() => readTokenUseCase(any())).thenAnswer(
        (_) async => const Result<Failure, String?>.success(null),
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const SetSplashEvent()),
      wait: normalWait,
      expect: () => [
        isA<SplashState>().having((s) => s.status, 'status', Statuses.loading),
        isA<SplashState>()
            .having((s) => s.status, 'status', Statuses.success)
            .having((s) => s.readToken, 'readToken', null),
      ],
    );

    blocTest<SplashBloc, SplashState>(
      'use case returns failure -> error',
      setUp: () => when(() => readTokenUseCase(any())).thenAnswer(
        (_) async => const Result<Failure, String?>.failure(
          CustomFailure(title: 'boom'),
        ),
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const SetSplashEvent()),
      wait: normalWait,
      expect: () => [
        isA<SplashState>().having((s) => s.status, 'status', Statuses.loading),
        isA<SplashState>().having((s) => s.status, 'status', Statuses.error),
      ],
    );

    // Регрессия: на Xiaomi MIUI/A15 secure storage кидает не-Failure
    // PlatformException; раньше convertError перебрасывал его и splash
    // застревал в loading. Теперь catch переводит в error.
    blocTest<SplashBloc, SplashState>(
      'use case throws non-Failure -> error (no hang in loading)',
      setUp: () => when(() => readTokenUseCase(any()))
          .thenThrow(Exception('keystore BAD_DECRYPT')),
      build: buildBloc,
      act: (bloc) => bloc.add(const SetSplashEvent()),
      wait: normalWait,
      expect: () => [
        isA<SplashState>().having((s) => s.status, 'status', Statuses.loading),
        isA<SplashState>().having((s) => s.status, 'status', Statuses.error),
      ],
    );

    // Регрессия: нативный вызов Keystore подвисает (Future не резолвится).
    // timeout(5s) переводит в error вместо вечного splash.
    blocTest<SplashBloc, SplashState>(
      'use case never completes -> error via timeout',
      setUp: () => when(() => readTokenUseCase(any())).thenAnswer(
        (_) => Completer<Result<Failure, String?>>().future,
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const SetSplashEvent()),
      wait: timeoutWait,
      expect: () => [
        isA<SplashState>().having((s) => s.status, 'status', Statuses.loading),
        isA<SplashState>().having((s) => s.status, 'status', Statuses.error),
      ],
    );
  });
}
