abstract interface class TokenRepository {
  /// Обновляет пару токенов по refresh-токену (single-flight).
  /// Бросает [NoConnectionFailure] при отсутствии сети и
  /// [InvalidRefreshTokenFailure], если токена нет или бэк его отверг.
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

  /// true — access-токен есть и локально не истёк (по exp из JWT).
  Future<bool> isAccessTokenValid();

  /// true — refresh-токен есть и локально не истёк (по exp из JWT).
  Future<bool> isRefreshTokenValid();
}
