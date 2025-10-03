import 'package:calendars/calendars.dart';

class EditEventUseCaseParams {
  const EditEventUseCaseParams({
    required this.calendarId,
    required this.appleEventModel,
  });
  final String calendarId;
  final AppleEventModel appleEventModel;
}
