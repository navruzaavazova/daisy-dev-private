import 'package:actions/actions.dart';

class ActivityUseCaseParams {
  const ActivityUseCaseParams({
    required this.customActivityId,
    this.event,
    this.title,
    this.startTime,
    this.endTime,
    required this.subCategory,
    required this.status,
    this.id,
    this.source,
  });
  final String customActivityId;
  final int? event;
  final String? title;
  final DateTime? startTime;
  final DateTime? endTime;
  final int subCategory;
  final String status;
  final ActivityId? id;
  final String? source;
}
