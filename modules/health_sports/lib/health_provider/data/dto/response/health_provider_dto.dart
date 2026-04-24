import 'package:freezed_annotation/freezed_annotation.dart';
part 'health_provider_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  explicitToJson: true,
)
class HealthProviderDto {
  const HealthProviderDto({
    required this.id,
    required this.provider,
    required this.providerDisplay,
    required this.isMain,
    required this.isSynced,
    required this.syncedAt,
    required this.lastSyncedAt,
    required this.createdAt,
  });

  factory HealthProviderDto.fromJson(Map<String, dynamic> json) => _$HealthProviderDtoFromJson(json);

  Map<String, dynamic> toJson() => _HealthProviderDtoToJson(this);

  final int id;
  final String provider;
  final String providerDisplay;
  final bool isMain;
  final bool isSynced;
  final DateTime? syncedAt;
  final DateTime? lastSyncedAt;
  final DateTime? createdAt;
}
//  {
//     "id": 1,
//     "provider": "garmin",
//     "provider_display": "Garmin",
//     "is_main": true,
//     "is_synced": true,
//     "synced_at": "2024-08-07T10:30:00Z",
//     "last_synced_at": "2024-08-06T08:45:00Z",
//     "created_at": "2024-07-15T09:00:00Z"
//   },
