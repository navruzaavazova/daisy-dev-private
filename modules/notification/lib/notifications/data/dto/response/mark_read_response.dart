import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

part 'mark_read_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class MarkReadResponse extends BaseResponse<MarkReadDto> {
  MarkReadResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory MarkReadResponse.fromJson(Map<String, dynamic> json) =>
      _$MarkReadResponseFromJson(json);
}
