import 'package:freezed_annotation/freezed_annotation.dart';

part 'operations_by_type_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class OperationsByTypeDto {
  const OperationsByTypeDto({
    required this.create,
    required this.update,
    required this.delete,
  });
  factory OperationsByTypeDto.fromJson(Map<String, dynamic> json) => _$OperationsByTypeDtoFromJson(json);

  final int create;
  final int update;
  final int delete;
}

// Example JSON response
// {
//   "success": true,
//   "detail": "Voice log handled successfully.",
//   "transcription": "Create a new task called 'Review project proposal' with high priority",
//   "stats": {
//     "total_operations": 1,
//     "successful_operations": 1,
//     "failed_operations": 0,
//     "operations_by_type": {
//       "create": 1,
//       "update": 0,
//       "delete": 0
//     }
//   }
// }
