import 'package:common_base/common_base.dart';

class GoogleFitPermissionStorage {
  GoogleFitPermissionStorage({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  Future<void> saveSyncEnabled(bool value) async {
    await _localStorage.setBool(LocalStorageKey.isGoogleFitSync, value);
  }

  bool getSyncEnabled() {
    return _localStorage.getBool(LocalStorageKey.isGoogleFitSync) ?? false;
  }
}
