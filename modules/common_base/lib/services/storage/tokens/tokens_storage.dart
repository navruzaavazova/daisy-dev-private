abstract interface class TokensStorage {
  Future<String?> readAccessToken();

  Future<String?> readRefreshToken();

  Future<DateTime?> readAccessTokenExpirationDate();

  Future<DateTime?> readRefreshTokenExpirationDate();

  Future<void> writeAccessToken(String value);

  Future<void> writeAccessTokenExpirationDate(DateTime? value);

  Future<void> clearAccessToken();

  Future<void> writeRefreshToken(String value);

  Future<void> writeRefreshTokenExpirationDate(DateTime? value);

  Future<void> clear();
}
