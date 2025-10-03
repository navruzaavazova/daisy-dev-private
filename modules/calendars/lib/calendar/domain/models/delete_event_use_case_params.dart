class DeleteEventUseCaseParams {
  const DeleteEventUseCaseParams({
    required this.eventId,
    required this.calendarId,
  });
  final String eventId;
  final String calendarId;
}
