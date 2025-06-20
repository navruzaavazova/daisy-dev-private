abstract class SecureStorage {
  Future<String?> getValue(String key);

  Future<void> setValue(
    String key,
    String value,
  );

  Future<void> deleteValue(String key);
}
