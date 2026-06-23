import 'package:common_base/common_base.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageImpl extends SecureStorage {
  // resetOnError: при повреждении ключа в AndroidKeyStore (частый кейс на
  // Xiaomi MIUI / Android 15 после обновления ОС или восстановления из бэкапа)
  // плагин чистит битую запись вместо вечного броска PlatformException.
  // Пользователь увидит экран start и перелогинится, а не зависнет на splash.
  final FlutterSecureStorage storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(resetOnError: true),
  );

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
