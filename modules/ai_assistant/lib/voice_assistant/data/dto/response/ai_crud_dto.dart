import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_crud_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class AiCrudDto {
  const AiCrudDto({
    required this.success,
    required this.detail,
    required this.transcription,
  });
  factory AiCrudDto.fromJson(Map<String, dynamic> json) => _$AiCrudDtoFromJson(json);

  final bool success;
  final String detail;
  final String transcription;
}
// Example JSON response
// {
// {
//   "success": true,
//   "detail": "Text prompt handled successfully.",
//   "transcription": "Create a new task called 'Review project proposal' with high priority",
//   "execution_result": {
//     "created": [
//       {
//         "id": 1,
//         "title": "Review project proposal",
//         "priority": "high"
//       }
//     ],
//     "updated": [],
//     "deleted": []
//   },
//   "statistics": {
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
