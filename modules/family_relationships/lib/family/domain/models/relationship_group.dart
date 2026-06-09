/// A relationship group shown in the Family screen's "Relationships" grid
/// (e.g. Family, Parents, Friends, Relatives).
///
/// Icon and colour are deliberately not part of this model — they come from the
/// app's design system, not the API.
class RelationshipGroup {
  const RelationshipGroup({
    required this.id,
    required this.name,
    required this.memberCount,
    required this.weeklyTargetInteractions,
  });

  final int id;
  final String name;
  final int memberCount;

  /// Target number of interactions per week for this group (0 if unset).
  final int weeklyTargetInteractions;
}
