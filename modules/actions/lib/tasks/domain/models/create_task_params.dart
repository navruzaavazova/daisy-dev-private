/// Domain-layer envelope for `POST /api/v1/tasks/`. Keeps the data layer
/// ignorant of how the flow stitches the body together (current rule: a
/// whole-day task gets `start_time = day 00:00:00 UTC`, `end_time = day
/// 23:59:59 UTC`). Refine when the flow grows real time pickers.
class CreateTaskParams {
  const CreateTaskParams({
    required this.title,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.isVoiceAdded,
  });

  final String title;
  final DateTime startTime;
  final DateTime endTime;
  final String status;
  final bool isVoiceAdded;
}
