import 'package:freezed_annotation/freezed_annotation.dart';

part 'mark_all_read_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class MarkAllReadRequestDto {
  const MarkAllReadRequestDto({
    this.category,
  });

  final String? category;

  Map<String, dynamic> toJson() => _$MarkAllReadRequestDtoToJson(this);
}
