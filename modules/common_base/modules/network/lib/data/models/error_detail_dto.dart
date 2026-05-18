import 'package:json_annotation/json_annotation.dart';

part 'error_detail_dto.g.dart';

@JsonSerializable()
class ErrorDetailDto {
  const ErrorDetailDto(
      {this.code,
      this.message,
      });

  factory ErrorDetailDto.fromJson(Map<String, dynamic> json) =>
      _$ErrorDetailDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorDetailDtoToJson(this);

  @JsonKey(name: 'code')
  final String? code;

  @JsonKey(name: 'message')
  final String? message;
}
