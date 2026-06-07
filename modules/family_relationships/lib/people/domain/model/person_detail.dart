/// A person's full profile, from `GET /relationships/people/{id}/`.
class PersonDetail {
  const PersonDetail({
    required this.id,
    required this.displayName,
    this.email,
    this.phone,
    this.avatarUrl,
    this.birthday,
    this.location,
    this.notes,
    this.recentInteractions = const [],
  });

  final int id;
  final String displayName;
  final String? email;
  final String? phone;
  final String? avatarUrl;

  /// ISO date string (e.g. "2026-06-07"); formatted for display in the UI.
  final String? birthday;
  final String? location;
  final String? notes;

  /// Free-text recent interaction summaries (the API returns a list of
  /// strings, not structured events).
  final List<String> recentInteractions;

  bool get hasAvatar => avatarUrl != null && avatarUrl!.isNotEmpty;

  String get initials {
    final parts =
        displayName.trim().split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}
