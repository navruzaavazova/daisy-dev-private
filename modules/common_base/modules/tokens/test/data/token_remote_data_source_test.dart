import 'dart:typed_data';

import 'package:common_base/common_base.dart' show TokensStorage;
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';
import 'package:tokens/tokens.dart';

/// Всегда отвечает заданным статусом/телом — сеть не нужна.
class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.statusCode, [this.body = '{}']);

  final int statusCode;
  final String body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      body,
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _InMemoryTokensStorage implements TokensStorage {
  String? access;
  String? refresh;

  @override
  Future<String?> readAccessToken() async => access;

  @override
  Future<String?> readRefreshToken() async => refresh;

  @override
  Future<void> writeAccessToken(String value) async => access = value;

  @override
  Future<void> writeRefreshToken(String value) async => refresh = value;

  @override
  Future<void> clearAccessToken() async => access = null;

  @override
  Future<void> clear() async {
    access = null;
    refresh = null;
  }

  @override
  Future<DateTime?> readAccessTokenExpirationDate() async => null;

  @override
  Future<DateTime?> readRefreshTokenExpirationDate() async => null;

  @override
  Future<void> writeAccessTokenExpirationDate(DateTime? value) async {}

  @override
  Future<void> writeRefreshTokenExpirationDate(DateTime? value) async {}
}

void main() {
  late _InMemoryTokensStorage storage;

  TokenRemoteDataSourceImpl buildSource(int statusCode, [String body = '{}']) {
    final dio = Dio(BaseOptions(baseUrl: 'https://test.local'))
      ..httpClientAdapter = _StubAdapter(statusCode, body);
    return TokenRemoteDataSourceImpl(dioClient: dio, tokensStorage: storage);
  }

  setUp(() {
    storage = _InMemoryTokensStorage()
      ..access = 'stored-access'
      ..refresh = 'stored-refresh';
  });

  group('TokenRemoteDataSourceImpl.verifyToken', () {
    test('200 → true, storage не тронут', () async {
      final result = await buildSource(200).verifyToken('any-token');

      expect(result, isTrue);
      expect(storage.refresh, 'stored-refresh');
    });

    test('401 (битый токен) → false + storage очищен', () async {
      final result = await buildSource(401).verifyToken('broken-token');

      expect(result, isFalse);
      expect(storage.access, isNull);
      expect(storage.refresh, isNull);
    });

    test('400 (ротированный/blacklisted refresh) → false + storage очищен', () async {
      final result = await buildSource(400).verifyToken('rotated-token');

      expect(result, isFalse);
      expect(storage.access, isNull);
      expect(storage.refresh, isNull);
    });

    test('500 → UnhandledFailure, storage не тронут', () async {
      await expectLater(
        buildSource(500).verifyToken('any-token'),
        throwsA(isA<UnhandledFailure>()),
      );
      expect(storage.refresh, 'stored-refresh');
    });
  });

  group('TokenRemoteDataSourceImpl.getNewTokens', () {
    test('401 → InvalidRefreshTokenFailure, storage НЕ чистится (арбитр — verify)',
        () async {
      await expectLater(
        buildSource(401).getNewTokens('rotated-refresh'),
        throwsA(isA<InvalidRefreshTokenFailure>()),
      );
      expect(storage.refresh, 'stored-refresh');
    });

    test('200 → возвращает новую пару токенов', () async {
      const body = '{"success":true,"message":"ok",'
          '"data":{"access":"new-access","refresh":"new-refresh"}}';

      final tokens = await buildSource(200, body).getNewTokens('stored-refresh');

      expect(tokens.access, 'new-access');
      expect(tokens.refresh, 'new-refresh');
    });
  });
}
