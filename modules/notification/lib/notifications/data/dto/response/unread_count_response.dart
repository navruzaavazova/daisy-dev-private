import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

part 'unread_count_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UnreadCountResponse extends BaseResponse<UnreadCountDto> {
  UnreadCountResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory UnreadCountResponse.fromJson(Map<String, dynamic> json) =>
      _$UnreadCountResponseFromJson(json);
}
