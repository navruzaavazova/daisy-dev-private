import 'package:ai_assistant/ai_assistant.dart';

extension OperationsByTypeMapper on OperationsByTypeDto {
  OperationsByTypeModel toEntity() {
    return OperationsByTypeModel(
      create: create,
      update: update,
      delete: delete,
    );
  }
}
