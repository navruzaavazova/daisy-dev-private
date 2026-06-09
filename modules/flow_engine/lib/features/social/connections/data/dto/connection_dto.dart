import 'package:flow_engine/features/social/connections/data/dto/person_dto.dart';

/// A single relationship connection row.
class ConnectionDto {
  const ConnectionDto({
    required this.id,
    required this.person,
    this.type,
    this.typeDisplay,
    this.interactionScore,
    this.lastContactedAt,
    this.notes,
  });

  factory ConnectionDto.fromJson(Map<String, dynamic> json) => ConnectionDto(
        id: json['id'] as int,
        person: PersonDto.fromJson(json['person'] as Map<String, dynamic>),
        type: json['type'] as String?,
        typeDisplay: json['type_display'] as String?,
        interactionScore: (json['interaction_score'] as num?)?.toInt(),
        lastContactedAt: json['last_contacted_at'] == null
            ? null
            : DateTime.tryParse(json['last_contacted_at'] as String),
        notes: json['notes'] as String?,
      );

  final int id;
  final PersonDto person;
  final String? type;
  final String? typeDisplay;
  final int? interactionScore;
  final DateTime? lastContactedAt;
  final String? notes;
}
