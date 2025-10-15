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

  ActivityListModel copyWith({
    int? count,
    String? next,
    String? previous,
    List<ActivityResponseModel>? results,
  }) {
    return ActivityListModel(
      count: count ?? this.count,
      next: next ?? this.next,
      previous: previous ?? this.previous,
      results: results ?? this.results,
    );
  }
}
