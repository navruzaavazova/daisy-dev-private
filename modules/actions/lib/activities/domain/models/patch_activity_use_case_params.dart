import 'package:actions/actions.dart';

class PatchActivityUseCaseParams {
  const PatchActivityUseCaseParams({
    required this.customActivityId,
    required this.subCategory,
    required this.status,
    required this.activityId,
    this.eventId,
    this.title,
    this.startTime,
    this.endTime,
  });
  final String customActivityId;
  final int? eventId;
  final String? title;
  final DateTime? startTime;
  final DateTime? endTime;
  final int subCategory;
  final String status;
  final ActivityId activityId;
}
