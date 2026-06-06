import 'package:family_relationships/people/domain/model/person.dart';

/// One page of the people directory plus whether more pages follow.
class PeoplePage {
  const PeoplePage({
    required this.count,
    required this.hasNext,
    required this.results,
  });

  /// Total number of people matching the query (across all pages).
  final int count;

  /// Whether the API reported a following page to load.
  final bool hasNext;

  final List<Person> results;
}
