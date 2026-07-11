import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tokens/tokens.dart';

class _MockTokenRepository extends Mock implements TokenRepository {}

void main() {
  late _MockTokenRepository repository;
  late CheckSessionUseCase useCase;

  setUp(() {
    repository = _MockTokenRepository();
    useCase = CheckSessionUseCase(repository: repository);
  });

  group('CheckSessionUseCase', () {
    test('refresh token locally valid -> authenticated', () async {
      when(() => repository.isRefreshTokenValid()).thenAnswer((_) async => true);

      final result = await useCase(NoParams());

      result.fold(
        onFailure: (f) => fail('unexpected failure: $f'),
        onSuccess: (s) => expect(s, SplashSessionResult.authenticated),
      );
      // Проверка локальная — в сеть не ходим.
      verifyNever(() => repository.verifyToken());
    });

    test('refresh token missing or expired -> unauthenticated', () async {
      when(() => repository.isRefreshTokenValid()).thenAnswer((_) async => false);

      final result = await useCase(NoParams());

      result.fold(
        onFailure: (f) => fail('unexpected failure: $f'),
        onSuccess: (s) => expect(s, SplashSessionResult.unauthenticated),
      );
      verifyNever(() => repository.verifyToken());
    });
  });
}
