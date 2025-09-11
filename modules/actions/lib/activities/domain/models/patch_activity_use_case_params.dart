import 'package:actions/actions.dart';

class PatchActivityUseCaseParams {
  const PatchActivityUseCaseParams({
    required this.eventId,
    required this.title,
    required this.startTime,
    required this.endTime,
   required this.subCategory,
    required this.status,
    required this.activityId,
  });
  final int eventId;
  final String title;
  final DateTime startTime;
  final DateTime endTime;
  final int subCategory;
  final String status;
  final ActivityId activityId;
}
