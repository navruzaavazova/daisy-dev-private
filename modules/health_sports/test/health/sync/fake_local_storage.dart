import 'package:common_base/common_base.dart';

/// In-memory [LocalStorage] для тестов синка: настоящая реализация тянет
/// SharedPreferences и требует биндингов, а нам нужен только round-trip.
class FakeLocalStorage implements LocalStorage {
  final Map<LocalStorageKey, Object?> values = {};

  @override
  String? getString(LocalStorageKey key) => values[key] as String?;

  @override
  bool? getBool(LocalStorageKey key) => values[key] as bool?;

  @override
  int? getInt(LocalStorageKey key) => values[key] as int?;

  @override
  double? getDouble(LocalStorageKey key) => values[key] as double?;

  @override
  Future<void> setString(LocalStorageKey key, String value) async {
    values[key] = value;
  }

  @override
  Future<void> setBool(LocalStorageKey key, bool value) async {
    values[key] = value;
  }

  @override
  Future<void> setInt(LocalStorageKey key, int value) async {
    values[key] = value;
  }

  @override
  Future<void> setDouble(LocalStorageKey key, double value) async {
    values[key] = value;
  }

  @override
  Future<void> remove(LocalStorageKey key) async {
    values.remove(key);
  }
}
