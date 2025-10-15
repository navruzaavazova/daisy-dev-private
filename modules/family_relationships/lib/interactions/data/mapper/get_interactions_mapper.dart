import 'package:family_relationships/family_relationships.dart';

extension GetInteractionsMapper on GetInteractionsResponseDto {
  GetInteractionsModel toEntity() {
    return GetInteractionsModel(
      count: count,
      next: next,
      previous: previous,
      results: results
          .map(
            (e) => e.toEntity(),
          )
          .toList(),
    );
  }
}
