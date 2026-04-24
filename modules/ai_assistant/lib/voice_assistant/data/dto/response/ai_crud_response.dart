import 'package:ai_assistant/ai_assistant.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'ai_crud_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class AiCrudResponse extends BaseResponse<AiCrudDto> {
  AiCrudResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory AiCrudResponse.fromJson(Map<String, dynamic> json) =>
      _$AiCrudResponseFromJson(json);
}
