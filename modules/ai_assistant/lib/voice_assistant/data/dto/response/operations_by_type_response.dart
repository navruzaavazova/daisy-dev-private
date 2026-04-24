import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'operations_by_type_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class OperationsByTypeResponse extends BaseResponse<OperationsByTypeDto> {
  OperationsByTypeResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory OperationsByTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$OperationsByTypeResponseFromJson(json);
}
