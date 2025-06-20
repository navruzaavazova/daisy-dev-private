import 'package:common_base/common_base.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageImpl extends SecureStorage {
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  @override
  Future<void> deleteValue(String key) => storage.delete(key: key);

  @override
  Future<String?> getValue(String key) => storage.read(key: key);

  @override
  Future<void> setValue(
    String key,
    String value,
  ) =>
      storage.write(
        key: key,
        value: value,
      );
}
