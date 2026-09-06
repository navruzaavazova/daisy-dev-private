import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'support_request_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class SupportRequestResponse extends BaseResponse<Object?> {
  SupportRequestResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory SupportRequestResponse.fromJson(Map<String, dynamic> json) => _$SupportRequestResponseFromJson(json);
}
