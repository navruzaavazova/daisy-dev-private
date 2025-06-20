import 'package:common_base/common_base.dart';

class TokensStorageImpl implements TokensStorage {
  const TokensStorageImpl(this.storage);

  final SecureStorage storage;

  static const String accessTokenKey = 'accessToken';
  static const String refreshTokenKey = 'refreshToken';
  static const String accessTokenExpirationDateKey =
      'accessTokenExpirationDateKey';
  static const String refreshTokenExpirationDateKey =
      'refreshTokenExpirationDateKey';

  @override
  Future<void> clear() => Future.wait([
        clearAccessToken(),
        storage.deleteValue(refreshTokenKey),
        storage.deleteValue(refreshTokenExpirationDateKey),
      ]);

  @override
  Future<void> clearAccessToken() => Future.wait([
        storage.deleteValue(accessTokenKey),
        storage.deleteValue(accessTokenExpirationDateKey),
      ]);

  @override
  Future<String?> readAccessToken() => storage.getValue(accessTokenKey);

  @override
  Future<DateTime?> readAccessTokenExpirationDate() async {
    final result = await storage.getValue(accessTokenExpirationDateKey);

    if (result == null) return null;

    return DateTime.tryParse(result);
  }

  @override
  Future<String?> readRefreshToken() => storage.getValue(refreshTokenKey);

  @override
  Future<DateTime?> readRefreshTokenExpirationDate() async {
    final result = await storage.getValue(refreshTokenExpirationDateKey);

    if (result == null) return null;

    return DateTime.tryParse(result);
  }

  @override
  Future<void> writeAccessToken(String value) => storage.setValue(
        accessTokenKey,
        value,
      );

  @override
  Future<void> writeAccessTokenExpirationDate(DateTime? value) async {
    if (value == null) {
      return storage.deleteValue(accessTokenExpirationDateKey);
    }

    final date = value.toString();

    await storage.setValue(
      accessTokenExpirationDateKey,
      date,
    );
  }

  @override
  Future<void> writeRefreshToken(String value) => storage.setValue(
        refreshTokenKey,
        value,
      );

  @override
  Future<void> writeRefreshTokenExpirationDate(DateTime? value) async {
    if (value == null) {
      return storage.deleteValue(accessTokenExpirationDateKey);
    }

    final date = value.toString();

    await storage.setValue(
      accessTokenExpirationDateKey,
      date,
    );
  }
}
