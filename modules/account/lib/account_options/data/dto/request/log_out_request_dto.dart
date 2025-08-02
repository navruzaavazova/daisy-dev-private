import 'package:freezed_annotation/freezed_annotation.dart';

part 'log_out_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class LogOutRequestDto {
  const LogOutRequestDto({
    required this.refresh,

  });

  final String refresh;

  Map<String, dynamic> toJson() => _$LogOutRequestDtoToJson(this);
}
