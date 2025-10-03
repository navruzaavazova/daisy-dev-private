
class AddEventUseCaseParams {
  const AddEventUseCaseParams({
    required this.calendarId,
    required this.title,
    required this.startTime,
    required this.endTime,
  });
  final String calendarId;
  final String title;
  final DateTime startTime;
  final DateTime endTime;
}
