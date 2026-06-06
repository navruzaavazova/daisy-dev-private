/// A person in the user's relationships directory. Used as a selectable
/// attendee when planning a meet-up.
class Person {
  const Person({
    required this.id,
    required this.displayName,
    this.email,
    this.phone,
    this.avatarUrl,
    this.source,
    this.metrics,
  });

  final int id;
  final String displayName;
  final String? email;
  final String? phone;
  final String? avatarUrl;
  final String? source;

  /// Per-member metrics, present only for group members (else null).
  final Map<String, String>? metrics;

  bool get hasAvatar => avatarUrl != null && avatarUrl!.isNotEmpty;

  /// Best-effort secondary line for a list row (email, else phone).
  String? get subtitle {
    if (email != null && email!.isNotEmpty) return email;
    if (phone != null && phone!.isNotEmpty) return phone;
    return null;
  }

  String get initials {
    final parts =
        displayName.trim().split(' ').where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  // Identity is the id — selection sets/lists dedupe on it.
  @override
  bool operator ==(Object other) => other is Person && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
