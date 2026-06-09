import 'package:common_base/common_base.dart';

abstract interface class LocalStorage {
  Future<void> setString(LocalStorageKey key, String value);

  Future<void> setBool(LocalStorageKey key, bool value);

  Future<void> setInt(LocalStorageKey key, int value);

  Future<void> setDouble(LocalStorageKey key, double value);

  String? getString(LocalStorageKey key);

  bool? getBool(LocalStorageKey key);

  int? getInt(LocalStorageKey key);

  double? getDouble(LocalStorageKey key);

  Future<void> remove(LocalStorageKey key);
}
