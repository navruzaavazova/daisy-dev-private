import 'package:json_annotation/json_annotation.dart';
import 'package:network/network.dart';

part 'error_dto.g.dart';

@JsonSerializable()
class ErrorDto {
  const ErrorDto({
    this.error,
  });

  factory ErrorDto.fromJson(Map<String, dynamic> json) =>
      _$ErrorDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorDtoToJson(this);

  @JsonKey(name: 'error')
  final ErrorDetailDto? error;
}
