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

DioException _dio429({
  Map<String, dynamic>? body,
  String? retryAfter,
}) {
  final requestOptions = RequestOptions(path: '/ai/complete');

  return DioException(
    requestOptions: requestOptions,
    response: Response(
      requestOptions: requestOptions,
      statusCode: 429,
      data: body ?? <String, dynamic>{},
      headers: retryAfter == null
          ? null
          : Headers.fromMap({
              'retry-after': [retryAfter],
            }),
    ),
  );
}

void main() {
  late _MockTokenRepository tokenRepository;
  late _MockCrashReporter crashReporter;
  late NetworkErrorHandlerImpl handler;

  setUpAll(() {
    // Нужны для `any()` в verifyNever ниже: у Object и StackTrace нет
    // дефолтного значения, которое mocktail мог бы подставить сам.
    registerFallbackValue(Object());
    registerFallbackValue(StackTrace.empty);
  });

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

  group('NetworkErrorHandlerImpl 429', () {
    test('429 -> RateLimitFailure, not ServerFailure', () async {
      await expectLater(
        handler.tryCall<String>(() async => throw _dio429()),
        throwsA(isA<RateLimitFailure>().having((f) => f.statusCode, 'statusCode', 429)),
      );
    });

    test('keeps the backend copy so the UI can prefer it', () async {
      await expectLater(
        handler.tryCall<String>(
          () async => throw _dio429(
            body: {
              'error': {'code': 'ai_quota_exceeded', 'message': 'Free AI requests are used up.'},
            },
          ),
        ),
        throwsA(
          isA<RateLimitFailure>().having(
            (f) => f.errorDto?.message,
            'errorDto.message',
            'Free AI requests are used up.',
          ),
        ),
      );
    });

    test('parses Retry-After seconds', () async {
      await expectLater(
        handler.tryCall<String>(() async => throw _dio429(retryAfter: '120')),
        throwsA(
          isA<RateLimitFailure>().having(
            (f) => f.retryAfter,
            'retryAfter',
            const Duration(seconds: 120),
          ),
        ),
      );
    });

    test('Retry-After as an HTTP date is ignored rather than guessed', () async {
      await expectLater(
        handler.tryCall<String>(
          () async => throw _dio429(retryAfter: 'Wed, 21 Oct 2026 07:28:00 GMT'),
        ),
        throwsA(isA<RateLimitFailure>().having((f) => f.retryAfter, 'retryAfter', isNull)),
      );
    });

    test('is not reported as an incident — the limit is a normal answer', () async {
      await expectLater(
        handler.tryCall<String>(() async => throw _dio429()),
        throwsA(isA<RateLimitFailure>()),
      );

      verifyNever(
        () => crashReporter.recordNonFatal(
          any<Object>(),
          any<StackTrace>(),
          reason: any<String>(named: 'reason'),
        ),
      );
    });
  });
}
