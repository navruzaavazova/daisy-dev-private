import 'package:ai_assistant/ai_assistant.dart';

extension OperationsByTypeMapper on OperationsByTypeResponseDto {
  OperationsByTypeModel toEntity() {
    return OperationsByTypeModel(
      create: create,
      update: update,
      delete: delete,
    );
  }
}
