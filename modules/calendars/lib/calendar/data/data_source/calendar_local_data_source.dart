import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class CalendarLocalDataSource {
  CalendarLocalDataSource({required LocalStorage localStorage})
      : _localStorage = localStorage;
  final LocalStorage _localStorage;

  String? getAppleCalendarId() {
    return _localStorage.getString(
      LocalStorageKey.appleCalendarId,
    );
  }

  Future<void> saveAppleCalendarId(AppleCalendarModel calendarModel) async {
    await _localStorage.setString(
      LocalStorageKey.appleCalendarId,
      calendarModel.id,
    );
  }
}
