class GetEventsUseCaseParams {
  const GetEventsUseCaseParams({
    required this.calendarId,
    required this.from,
    required this.to,
  });
  final String calendarId;
  final DateTime from;
  final DateTime to;
}
