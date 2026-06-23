import 'package:json_annotation/json_annotation.dart';

part 'details_dto.g.dart';

@JsonSerializable()
class DetailsDto {
  const DetailsDto({
    this.nonFieldErrors,
  });

  factory DetailsDto.fromJson(Map<String, dynamic> json) => _$DetailsDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DetailsDtoToJson(this);

  @JsonKey(name: 'non_field_errors')
  final List<String>? nonFieldErrors;
}
