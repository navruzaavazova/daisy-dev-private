import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Страница списка сессий (DRF-пагинация).
class RelaxationSessionsListModel {
  const RelaxationSessionsListModel({
    required this.count,
    required this.results,
    this.next,
    this.previous,
  });

  final int count;
  final String? next;
  final String? previous;
  final List<RelaxationSessionModel> results;

  bool get hasNext => next != null && next!.isNotEmpty;

  RelaxationSessionsListModel copyWith({
    int? count,
    String? next,
    String? previous,
    List<RelaxationSessionModel>? results,
  }) {
    return RelaxationSessionsListModel(
      count: count ?? this.count,
      next: next ?? this.next,
      previous: previous ?? this.previous,
      results: results ?? this.results,
    );
  }
}
