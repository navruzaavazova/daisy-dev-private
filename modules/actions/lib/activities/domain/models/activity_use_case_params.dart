import 'package:actions/actions.dart';

class ActivityUseCaseParams {
  const ActivityUseCaseParams({
    required this.event,
    required this.title,
    required this.startTime,
    required this.endTime,
    required this.subCategory,
    required this.status,
    this.id,
  });
  final int event;
  final String title;
  final DateTime startTime;
  final DateTime endTime;
  final int subCategory;
  final String status;
  final ActivityId? id;
}
