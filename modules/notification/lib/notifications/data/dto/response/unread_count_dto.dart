import 'package:freezed_annotation/freezed_annotation.dart';

part 'unread_count_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UnreadCountDto {
  const UnreadCountDto({
    required this.unreadCount,
  });

  factory UnreadCountDto.fromJson(Map<String, dynamic> json) =>
      _$UnreadCountDtoFromJson(json);

  final int unreadCount;
}
