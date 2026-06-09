/// Maps a category label ("Family"/"Parents"/"Friends"/"Relatives") to the
/// backend `type` accepted by `POST /relationships/connections/`.
enum RelationshipType {
  family('family'),
  parent('parent'),
  friend('friend'),
  relative('relative');

  const RelationshipType(this.apiType);

  /// Value sent as the connection `type`.
  final String apiType;

  /// Resolves a UI label to a type. Defaults to [family] for unknown labels
  /// so a connection is always created with a valid type.
  static RelationshipType fromLabel(String? label) {
    switch (label?.trim().toLowerCase()) {
      case 'parents':
      case 'parent':
        return RelationshipType.parent;
      case 'friends':
      case 'friend':
        return RelationshipType.friend;
      case 'relatives':
      case 'relative':
        return RelationshipType.relative;
      case 'family':
      default:
        return RelationshipType.family;
    }
  }
}
