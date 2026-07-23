import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

part 'mark_all_read_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MarkAllReadResponse extends BaseResponse<MarkAllReadDto> {
  MarkAllReadResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory MarkAllReadResponse.fromJson(Map<String, dynamic> json) =>
      _$MarkAllReadResponseFromJson(json);
}
