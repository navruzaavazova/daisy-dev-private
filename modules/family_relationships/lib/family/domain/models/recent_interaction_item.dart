/// A single recent-interaction row on the Recent Interactions screen.
class RecentInteractionItem {
  const RecentInteractionItem({
    required this.name,
    required this.title,
    required this.date,
    required this.time,
    this.avatarUrl,
  });

  final String name;
  final String title;
  final String date;
  final String time;
  final String? avatarUrl;

  bool get hasAvatar => (avatarUrl?.trim().isNotEmpty) ?? false;
}

/// A labelled group of interactions ("Family", "Parents", "Relatives").
class RecentInteractionSection {
  const RecentInteractionSection({
    required this.title,
    required this.items,
  });

  final String title;
  final List<RecentInteractionItem> items;
}
