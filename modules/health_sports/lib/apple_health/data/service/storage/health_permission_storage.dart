import 'package:common_base/common_base.dart';

class HealthPermissionStorage {
  HealthPermissionStorage({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;


  Future<void> saveSyncEnabled(bool value) async {
    await _localStorage.setBool(LocalStorageKey.isAppleHealthSync, value);
  }

  bool getSyncEnabled() {
    return _localStorage.getBool(LocalStorageKey.isAppleHealthSync) ?? false;
  }
}
