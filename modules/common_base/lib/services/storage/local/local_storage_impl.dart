import 'package:common_base/common_base.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageImpl implements LocalStorage {
  const LocalStorageImpl({required SharedPreferences preferences}) : _preferences = preferences;
  final SharedPreferences _preferences;

  @override
  bool? getBool(LocalStorageKey key) {
    return _preferences.getBool(
      key.toString(),
    );
  }

  @override
  double? getDouble(LocalStorageKey key) {
    return _preferences.getDouble(
      key.toString(),
    );
  }

  @override
  int? getInt(LocalStorageKey key) {
    return _preferences.getInt(
      key.toString(),
    );
  }

  @override
  String? getString(LocalStorageKey key) {
    return _preferences.getString(
      key.toString(),
    );
  }

  @override
  Future<void> setBool(LocalStorageKey key, bool value) => _preferences.setBool(
        key.toString(),
        value,
      );

  @override
  Future<void> setDouble(LocalStorageKey key, double value) => _preferences.setDouble(
        key.toString(),
        value,
      );

  @override
  Future<void> setInt(LocalStorageKey key, int value) => _preferences.setInt(
        key.toString(),
        value,
      );

  @override
  Future<void> setString(LocalStorageKey key, String value) => _preferences.setString(
        key.toString(),
        value,
      );

  @override
  Future<void> remove(LocalStorageKey key) => _preferences.remove(
        key.toString(),
      );
}
