/// A member row on the category-detail screen.
class CategoryMember {
  const CategoryMember({
    required this.name,
    required this.title,
    this.avatarUrl,
  });

  final String name;
  final String title;
  final String? avatarUrl;

  bool get hasAvatar => (avatarUrl?.trim().isNotEmpty) ?? false;
}

/// Aggregated view of a relationship category (e.g. "Family"): the header
/// stats (interaction %, last contact, spend) plus its members.
class CategoryDetail {
  const CategoryDetail({
    required this.interactionPercent,
    required this.lastContact,
    required this.spend,
    required this.members,
  });

  final int interactionPercent;
  final String lastContact;
  final String spend;
  final List<CategoryMember> members;
}
