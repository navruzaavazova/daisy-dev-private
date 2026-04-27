import 'package:common_base/common_base.dart';

class GoogleCalendarLocalDataSource {
  GoogleCalendarLocalDataSource({required LocalStorage localStorage})
      : _localStorage = localStorage;

  final LocalStorage _localStorage;

  /// Сохраняем выбранный календарь
  Future<void> saveCalendarId(String id) async {
    await _localStorage.setString(LocalStorageKey.googleCalendarId, id);
  }

  String? getCalendarId() {
    return _localStorage.getString(LocalStorageKey.googleCalendarId);
  }

  /// Статус: авторизован ли пользователь
  Future<void> saveAuthorized(bool isAuthorized) async {
    await _localStorage.setBool(
        LocalStorageKey.isGoogleCalendarAuthorized, isAuthorized);
  }

  bool getAuthorized() {
    return _localStorage.getBool(LocalStorageKey.isGoogleCalendarAuthorized) ??
        false;
  }

  /// Статус: включена ли синхронизация
  Future<void> saveSyncEnabled(bool value) async {
    await _localStorage.setBool(LocalStorageKey.googleCalendarSync, value);
  }

  bool getSyncEnabled() {
    return _localStorage.getBool(LocalStorageKey.googleCalendarSync) ?? false;
  }
}
