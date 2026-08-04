import 'package:common_base/common_base.dart';

class HealthSyncSourceStorage {
  HealthSyncSourceStorage({required LocalStorage localStorage}) : _localStorage = localStorage;

  final LocalStorage _localStorage;

  Future<void> saveSource(String? value) async {
    await _localStorage.setString(LocalStorageKey.healthSyncSource, value ?? '');
  }

  String? getSource() {
    final value = _localStorage.getString(LocalStorageKey.healthSyncSource);
    return (value == null || value.isEmpty) ? null : value;
  }

  Future<void> saveGarminSynced(bool value) async {
    await _localStorage.setBool(LocalStorageKey.isGarminSynced, value);
  }

  Future<void> saveWhoopSynced(bool value) async {
    await _localStorage.setBool(LocalStorageKey.isWhoopSynced, value);
  }

  bool getGarminSynced() {
    return _localStorage.getBool(LocalStorageKey.isGarminSynced) ?? false;
  }

  bool getWhoopSynced() {
    return _localStorage.getBool(LocalStorageKey.isWhoopSynced) ?? false;
  }

  Future<void> saveGarminId(int id) async {
    await _localStorage.setInt(LocalStorageKey.garminProviderId, id);
  }

  int? getGarminId() {
    return _localStorage.getInt(LocalStorageKey.garminProviderId);
  }

  Future<void> saveWhoopId(int id) async {
    await _localStorage.setInt(LocalStorageKey.whoopProviderId, id);
  }

  int? getWhoopId() {
    return _localStorage.getInt(LocalStorageKey.whoopProviderId);
  }

  Future<void> saveGarminMain(bool value) async {
    await _localStorage.setBool(LocalStorageKey.isGarminMain, value);
  }

  bool getGarminMain() {
    return _localStorage.getBool(LocalStorageKey.isGarminMain) ?? false;
  }

  Future<void> saveWhoopMain(bool value) async {
    await _localStorage.setBool(LocalStorageKey.isWhoopMain, value);
  }

  bool getWhoopMain() {
    return _localStorage.getBool(LocalStorageKey.isWhoopMain) ?? false;
  }

  // Wipes every health-sync key. Called on log out so a previous account's
  // synced devices (Garmin/Whoop) never leak into the next session on the
  // same device — these flags live in SharedPreferences, which the token
  // clear path doesn't touch.
  //
  // The Apple Health / Google Fit import state is wiped here too, and it is
  // not optional: those entries carry the previous account's `user` id and
  // activity ids, so keeping them would make the next account skip buckets it
  // never uploaded — and, worse, try to attach its measurements to someone
  // else's activities. The connect flags go with them, otherwise the new
  // account inherits a "granted" state it never agreed to.
  Future<void> clear() async {
    await Future.wait([
      _localStorage.remove(LocalStorageKey.healthSyncSource),
      _localStorage.remove(LocalStorageKey.isGarminSynced),
      _localStorage.remove(LocalStorageKey.isWhoopSynced),
      _localStorage.remove(LocalStorageKey.garminProviderId),
      _localStorage.remove(LocalStorageKey.whoopProviderId),
      _localStorage.remove(LocalStorageKey.isGarminMain),
      _localStorage.remove(LocalStorageKey.isWhoopMain),
      _localStorage.remove(LocalStorageKey.appleHealthSyncState),
      _localStorage.remove(LocalStorageKey.googleFitSyncState),
      _localStorage.remove(LocalStorageKey.isAppleHealthSync),
      _localStorage.remove(LocalStorageKey.isGoogleFitSync),
    ]);
  }
}
