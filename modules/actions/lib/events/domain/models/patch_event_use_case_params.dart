import 'package:actions/actions.dart';

class PatchEventUseCasParams {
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
    this.isSyncedWithAppleCalendar,
    this.relatedPeople,
  });
  final String? customEventId;
  final int? task;
  final String? title;
  final String? description;
  final DateTime? startTime;
  final DateTime? endTime;
  final int? subCategory;
  final String? status;
  final bool? isSyncedWithGoogleCalendar;
  final bool? isSyncedWithAppleCalendar;
  final List<int>? relatedPeople;
  final EventId id;
}
