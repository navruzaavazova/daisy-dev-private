import 'package:actions/actions.dart';

extension ActivitiesListMapper on ActivitiesListDto {
  ActivityListModel toEntity() {
    return ActivityListModel(
      count: count,
      next: next,
      previous: previous,
      results: results.map((dto) => dto.toEntity()).toList(),
    );
  }
}
