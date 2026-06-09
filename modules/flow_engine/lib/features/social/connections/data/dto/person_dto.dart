/// Person nested inside a relationship connection.
///
/// Hand-written `fromJson` (no codegen) because `flow_engine` intentionally
/// ships without a build_runner toolchain — see the feature README note.
class PersonDto {
  const PersonDto({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.avatar,
    this.source,
  });

  factory PersonDto.fromJson(Map<String, dynamic> json) => PersonDto(
        id: json['id'] as int,
        name: json['name'] as String? ?? '',
        email: json['email'] as String?,
        phone: json['phone'] as String?,
        avatar: json['avatar'] as String?,
        source: json['source'] as String?,
      );

  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? avatar;
  final String? source;
}
