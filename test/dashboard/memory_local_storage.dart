import 'package:common_base/common_base.dart';

/// In-memory [LocalStorage] for tests, matching the `_MemoryStorage` pattern
/// already used in `test/home_summary`.
class MemoryLocalStorage implements LocalStorage {
  final values = <LocalStorageKey, Object>{};

  /// Counts writes, so a test can assert something was persisted once and not
  /// rewritten on a later read-through.
  final writes = <LocalStorageKey, int>{};

  @override
  String? getString(LocalStorageKey key) => values[key] as String?;

  @override
  bool? getBool(LocalStorageKey key) => values[key] as bool?;

  @override
  int? getInt(LocalStorageKey key) => values[key] as int?;

  @override
  double? getDouble(LocalStorageKey key) => values[key] as double?;

  @override
  Future<void> setString(LocalStorageKey key, String value) async =>
      _set(key, value);

  @override
  Future<void> setBool(LocalStorageKey key, bool value) async =>
      _set(key, value);

  @override
  Future<void> setInt(LocalStorageKey key, int value) async => _set(key, value);

  @override
  Future<void> setDouble(LocalStorageKey key, double value) async =>
      _set(key, value);

  @override
  Future<void> remove(LocalStorageKey key) async => values.remove(key);

  void _set(LocalStorageKey key, Object value) {
    values[key] = value;
    writes[key] = (writes[key] ?? 0) + 1;
  }
}
