import 'package:freezed_annotation/freezed_annotation.dart';

part 'mark_all_read_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MarkAllReadDto {
  const MarkAllReadDto({
    required this.updatedCount,
    required this.unreadCount,
  });

  factory MarkAllReadDto.fromJson(Map<String, dynamic> json) =>
      _$MarkAllReadDtoFromJson(json);

  final int updatedCount;
  final int unreadCount;
}
