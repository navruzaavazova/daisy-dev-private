import 'package:freezed_annotation/freezed_annotation.dart';

part 'mark_read_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MarkReadDto {
  const MarkReadDto({
    required this.id,
    required this.isRead,
    required this.unreadCount,
    this.readAt,
  });

  factory MarkReadDto.fromJson(Map<String, dynamic> json) =>
      _$MarkReadDtoFromJson(json);

  final String id;
  final bool isRead;
  final DateTime? readAt;
  final int unreadCount;
}
