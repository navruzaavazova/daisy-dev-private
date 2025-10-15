import 'package:family_relationships/family_relationships.dart';

class GetInteractionsModel {
  const GetInteractionsModel({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  final int count;
  final String? next;
  final String? previous;
  final List<InteractionModel> results;

  GetInteractionsModel copyWith({
    int? count,
    String? next,
    String? previous,
    List<InteractionModel>? results,
  }) {
    return GetInteractionsModel(
      count: count ?? this.count,
      next: next ?? this.next,
      previous: previous ?? this.previous,
      results: results ?? this.results,
    );
  }
}
