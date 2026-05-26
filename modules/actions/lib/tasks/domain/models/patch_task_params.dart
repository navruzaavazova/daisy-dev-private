/// Domain-layer envelope for `PATCH /api/v1/tasks/{id}`. [id] targets the
/// task; every other field is optional — only the ones set are sent (partial
/// update). DateTimes are kept as `DateTime` here; the data layer normalizes
/// to UTC ISO-8601 at the boundary, same as [CreateTaskParams].
class PatchTaskParams {
  const PatchTaskParams({
    required this.id,
    this.title,
    this.startTime,
    this.endTime,
    this.status,
    this.isVoiceAdded,
  });

  final int id;
  final String? title;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? status;
  final bool? isVoiceAdded;
}
