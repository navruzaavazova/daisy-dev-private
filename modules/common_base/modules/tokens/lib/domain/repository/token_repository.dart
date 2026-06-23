abstract interface class TokenRepository {
  Future<void> refreshToken();

  /// Серверная проверка сессии: шлёт refresh-токен на /token/verify/.
  /// true — сессия жива; false — токена нет или он отвергнут (storage очищен).
  /// Бросает [NoConnectionFailure] при отсутствии сети.
  Future<bool> verifyToken();

  Future<String?> getRefreshToken();

  Future<String?> getAccessToken();

  Future<void> saveAccessToken(String value);

  Future<void> saveRefreshToken(String value);

  Future<void> clear();

  Future<bool> isAccessTokenValid();

  Future<bool> isRefreshTokenValid();
}
