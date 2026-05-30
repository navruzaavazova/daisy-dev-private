/// Maps the subcategory label chosen in [SubcategoryStepWidget]
/// ("Family"/"Parents"/"Friends"/"Relatives") to the backend `type` query
/// param accepted by `GET /relationships/connections/`.
///
/// Returns null for unknown labels so the caller fetches *all* connections
/// rather than filtering on a bogus type.
enum RelationshipType {
  family('family'),
  parent('parent'),
  friend('friend'),
  relative('relative');

  const RelationshipType(this.queryParam);

  final String queryParam;

  static String? queryParamForLabel(String? label) {
    switch (label?.trim().toLowerCase()) {
      case 'family':
        return RelationshipType.family.queryParam;
      case 'parents':
      case 'parent':
        return RelationshipType.parent.queryParam;
      case 'friends':
      case 'friend':
        return RelationshipType.friend.queryParam;
      case 'relatives':
      case 'relative':
        return RelationshipType.relative.queryParam;
      default:
        return null;
    }
  }
}
