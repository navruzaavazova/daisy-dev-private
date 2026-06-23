import 'dart:async';

import 'package:auth/auth.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockCheckSessionUseCase extends Mock implements CheckSessionUseCase {}

void main() {
  late _MockCheckSessionUseCase checkSessionUseCase;

  setUpAll(() {
    registerFallbackValue(NoParams());
  });

  setUp(() {
    checkSessionUseCase = _MockCheckSessionUseCase();
  });

  SplashBloc buildBloc() =>
      SplashBloc(checkSessionUseCase: checkSessionUseCase);

  // Хендлер делает Future.delayed(3s) перед verify + timeout(5s),
  // поэтому blocTest должен дождаться завершения асинхронных операций.
  const normalWait = Duration(seconds: 4);
  const timeoutWait = Duration(seconds: 9);

  group('SplashBloc', () {
    blocTest<SplashBloc, SplashState>(
      'session valid -> loading, then success with authenticated',
      setUp: () => when(() => checkSessionUseCase(any())).thenAnswer(
        (_) async => const Result<Failure, SplashSessionResult>.success(
          SplashSessionResult.authenticated,
        ),
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const SetSplashEvent()),
      wait: normalWait,
      expect: () => [
        isA<SplashState>().having((s) => s.status, 'status', Statuses.loading),
        isA<SplashState>()
            .having((s) => s.status, 'status', Statuses.success)
            .having(
              (s) => s.session,
              'session',
              SplashSessionResult.authenticated,
            ),
      ],
    );

    blocTest<SplashBloc, SplashState>(
      'no token -> success with unauthenticated (screen routes to start)',
      setUp: () => when(() => checkSessionUseCase(any())).thenAnswer(
        (_) async => const Result<Failure, SplashSessionResult>.success(
          SplashSessionResult.unauthenticated,
        ),
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const SetSplashEvent()),
      wait: normalWait,
      expect: () => [
        isA<SplashState>().having((s) => s.status, 'status', Statuses.loading),
        isA<SplashState>()
            .having((s) => s.status, 'status', Statuses.success)
            .having(
              (s) => s.session,
              'session',
              SplashSessionResult.unauthenticated,
            ),
      ],
    );

    blocTest<SplashBloc, SplashState>(
      'offline -> success with offline (screen routes to main)',
      setUp: () => when(() => checkSessionUseCase(any())).thenAnswer(
        (_) async => const Result<Failure, SplashSessionResult>.success(
          SplashSessionResult.offline,
        ),
      ),
      build: buildBloc,
      act: (bloc) => bloc.add(const SetSplashEvent()),
      wait: normalWait,
      expect: () => [
        isA<SplashState>().having((s) => s.status, 'status', Statuses.loading),
        isA<SplashState>()
            .having((s) => s.status, 'status', Statuses.success)
            .having(
              (s) => s.session,
              'session',
              SplashSessionResult.offline,
            ),
      ],
    );

    blocTest<SplashBloc, SplashState>(
      'use case returns failure -> error',
      setUp: () => when(() => checkSessionUseCase(any())).thenAnswer(
        (_) async => const Result<Failure, SplashSessionResult>.failure(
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
      setUp: () => when(() => checkSessionUseCase(any()))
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
      setUp: () => when(() => checkSessionUseCase(any())).thenAnswer(
        (_) => Completer<Result<Failure, SplashSessionResult>>().future,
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
