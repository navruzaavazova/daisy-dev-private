import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';
import 'package:talker/talker.dart';
import 'package:tokens/tokens.dart';

class _MockTokenRepository extends Mock implements TokenRepository {}

class _MockTalker extends Mock implements Talker {}

class _MockCrashReporter extends Mock implements CrashReporter {}

DioException _dio401() {
  final requestOptions = RequestOptions(path: '/test');

  return DioException(
    requestOptions: requestOptions,
    response: Response(
      requestOptions: requestOptions,
      statusCode: 401,
      data: <String, dynamic>{},
    ),
  );
}

void main() {
  late _MockTokenRepository tokenRepository;
  late _MockCrashReporter crashReporter;
  late NetworkErrorHandlerImpl handler;

  setUp(() {
    tokenRepository = _MockTokenRepository();
    crashReporter = _MockCrashReporter();
    handler = NetworkErrorHandlerImpl(tokenRepository, _MockTalker(), crashReporter);
  });

  group('NetworkErrorHandlerImpl 401 flow', () {
    test('401 -> refresh ok -> retries original call and returns result', () async {
      when(() => tokenRepository.refreshToken()).thenAnswer((_) async {});

      var calls = 0;
      final result = await handler.tryCall<String>(() async {
        calls++;
        if (calls == 1) throw _dio401();
        return 'ok';
      });

      expect(result, 'ok');
      expect(calls, 2);
      verify(() => tokenRepository.refreshToken()).called(1);
      verifyNever(() => tokenRepository.verifyToken());
    });

    test(
        '401 -> refresh rejected -> verify false -> '
        'InvalidRefreshTokenFailure (session expired)', () async {
      when(() => tokenRepository.refreshToken()).thenThrow(const InvalidRefreshTokenFailure());
      when(() => tokenRepository.verifyToken()).thenAnswer((_) async => false);

      await expectLater(
        handler.tryCall<String>(() async => throw _dio401()),
        throwsA(isA<InvalidRefreshTokenFailure>()),
      );
      verify(() => tokenRepository.verifyToken()).called(1);
    });

    test(
        '401 -> refresh rejected -> verify true -> '
        'ServerFailure without logout', () async {
      when(() => tokenRepository.refreshToken()).thenThrow(const InvalidRefreshTokenFailure());
      when(() => tokenRepository.verifyToken()).thenAnswer((_) async => true);

      await expectLater(
        handler.tryCall<String>(() async => throw _dio401()),
        throwsA(
          isA<ServerFailure>().having((f) => f.statusCode, 'statusCode', 401),
        ),
      );
    });

    test('retry still 401 -> ServerFailure without second refresh', () async {
      when(() => tokenRepository.refreshToken()).thenAnswer((_) async {});

      var calls = 0;
      await expectLater(
        handler.tryCall<String>(() async {
          calls++;
          throw _dio401();
        }),
        throwsA(isA<ServerFailure>()),
      );

      expect(calls, 2);
      verify(() => tokenRepository.refreshToken()).called(1);
      verifyNever(() => tokenRepository.verifyToken());
    });

    test('refresh throws NoConnectionFailure -> propagates without verify', () async {
      when(() => tokenRepository.refreshToken()).thenThrow(const NoConnectionFailure());

      await expectLater(
        handler.tryCall<String>(() async => throw _dio401()),
        throwsA(isA<NoConnectionFailure>()),
      );
      verifyNever(() => tokenRepository.verifyToken());
    });
  });
}
