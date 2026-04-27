import 'package:json_annotation/json_annotation.dart';

@JsonSerializable(
  genericArgumentFactories: true,
  fieldRename: FieldRename.snake,
)
class BaseResponse<T> {
  @JsonKey(name: 'data')
  final T? data;
  @JsonKey(name: 'success')
  final bool? success;
  @JsonKey(name: 'message')
  final String? message;

  const BaseResponse({
    required this.data,
    required this.success,
    required this.message,
  });
}
