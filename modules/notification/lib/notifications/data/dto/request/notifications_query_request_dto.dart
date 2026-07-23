import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifications_query_request_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
  includeIfNull: false,
)
class NotificationsQueryRequestDto {
  const NotificationsQueryRequestDto({
    this.category,
    this.cursor,
    this.limit,
    this.tz,
  });

  final String? category;
  final String? cursor;
  final int? limit;
  final String? tz;

  Map<String, dynamic> toJson() => _$NotificationsQueryRequestDtoToJson(this);
}
