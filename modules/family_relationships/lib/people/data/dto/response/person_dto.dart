/// Person object returned by the people endpoints.
///
/// Hand-parsed (no codegen). Tolerant of both shapes the API uses:
/// - `POST /relationships/people/` nests a person under `data` with `name`.
/// - `GET  /relationships/people/` returns `first_name`/`last_name`/
///   `display_name` (no single `name`), so [name] falls back across all three.
class PersonDto {
  const PersonDto({
    required this.id,
    required this.name,
    this.firstName,
    this.lastName,
    this.displayName,
    this.email,
    this.phone,
    this.avatar,
    this.source,
    this.birthday,
    this.location,
    this.notes,
    this.metrics,
  });

  factory PersonDto.fromJson(Map<String, dynamic> json) {
    final first = json['first_name'] as String?;
    final last = json['last_name'] as String?;
    final display = json['display_name'] as String?;
    final name = json['name'] as String?;

    final resolvedName = (name?.isNotEmpty ?? false)
        ? name!
        : (display?.isNotEmpty ?? false)
            ? display!
            : [first, last]
                .where((p) => p != null && p.isNotEmpty)
                .join(' ')
                .trim();

    final rawMetrics = json['metrics'];

    return PersonDto(
      id: json['id'] as int,
      name: resolvedName,
      firstName: first,
      lastName: last,
      displayName: display,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      avatar: json['avatar'] as String?,
      source: json['source'] as String?,
      birthday: json['birthday'] as String?,
      location: json['location'] as String?,
      notes: json['notes'] as String?,
      metrics: rawMetrics is Map
          ? rawMetrics.map(
              (k, v) => MapEntry(k.toString(), v?.toString() ?? ''),
            )
          : null,
    );
  }

  final int id;
  final String name;
  final String? firstName;
  final String? lastName;
  final String? displayName;
  final String? email;
  final String? phone;
  final String? avatar;
  final String? source;
  final String? birthday;
  final String? location;
  final String? notes;

  /// Free-form per-member metrics (group-members endpoint only). Values are
  /// stringified as the API returns an open-ended `additionalProp` map.
  final Map<String, String>? metrics;
}
