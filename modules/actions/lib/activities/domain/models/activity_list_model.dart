import 'package:actions/actions.dart';

class ActivityListModel {
  const ActivityListModel({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });
  final int count;
  final String? next;
  final String? previous;
  final List<ActivityResponseModel> results;
}
