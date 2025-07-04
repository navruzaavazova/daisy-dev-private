abstract interface class TokenRepository {
  Future<void> refreshToken();

  Future<String?> getRefreshToken();

  Future<String?> getAccessToken();

  Future<void> saveAccessToken(String value);

  Future<void> saveRefreshToken(String value);

  Future<void> clear();

  Future<bool> isAccessTokenValid();

  Future<bool> isRefreshTokenValid();
}
