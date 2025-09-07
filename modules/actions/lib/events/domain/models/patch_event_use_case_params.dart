import 'package:actions/actions.dart';

class PatchEventUseCasParams {
  final String? customEventId;
  final int? task;
  final String? title;
  final String? description;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? subCategory;
  final String? status;
  final bool? isSyncedWithGoogleCalendar;
  final List<int>? relatedPeople;
  final EventId id;
  const PatchEventUseCasParams({
    required this.id,
    this.customEventId,
    this.task,
    this.title,
    this.description,
    this.startTime,
    this.endTime,
    this.subCategory,
    this.status,
    this.isSyncedWithGoogleCalendar,
    this.relatedPeople,
  });
}
