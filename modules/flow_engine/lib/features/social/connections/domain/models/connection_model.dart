/// Domain model for a relationship connection — the UI-facing shape.
///
/// `subtitle` collapses the backend's notes/type_display into the single line
/// the contact picker renders under the name ("Spending quality time", …).
class ConnectionModel {
  const ConnectionModel({
    required this.id,
    required this.personId,
    required this.name,
    this.email,
    this.phone,
    this.avatar,
    this.type,
    this.typeDisplay,
    this.notes,
    this.interactionScore,
    this.lastContactedAt,
  });

  final int id;
  final int personId;
  final String name;
  final String? email;
  final String? phone;
  final String? avatar;
  final String? type;
  final String? typeDisplay;
  final String? notes;
  final int? interactionScore;
  final DateTime? lastContactedAt;

  /// Single secondary line for the list row. Prefers a human note, then the
  /// type label, else empty.
  String get subtitle {
    final note = notes?.trim();
    if (note != null && note.isNotEmpty) return note;
    final display = typeDisplay?.trim();
    if (display != null && display.isNotEmpty) return display;
    return '';
  }

  bool get hasAvatar => (avatar?.trim().isNotEmpty) ?? false;
}
