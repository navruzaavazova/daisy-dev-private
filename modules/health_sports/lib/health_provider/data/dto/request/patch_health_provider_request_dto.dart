import 'package:freezed_annotation/freezed_annotation.dart';

part 'patch_health_provider_request_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
class PatchHealthProviderRequestDto {
  const PatchHealthProviderRequestDto({required this.isMain});

  final bool isMain;

  Map<String, dynamic> toJson() => _$PatchHealthProviderRequestDtoToJson(this);
}
