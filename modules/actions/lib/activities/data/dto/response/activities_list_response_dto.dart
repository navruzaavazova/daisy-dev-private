import 'package:actions/actions.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'activities_list_response_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class ActivitiesListResponseDto {
  const ActivitiesListResponseDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });
  factory ActivitiesListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ActivitiesListResponseDtoFromJson(json);

  final int count;
  final String? next;
  final String? previous;
  final List<ActivityResponseDto> results;
}


// Example JSON response
// [
//   {
//     "count": 15,
//     "next": "http://api.example.com/activities/?page=2",
//     "previous": null,
//     "results": [
//       {
//         "id": 1,
//         "user": 1,
//         "event": 5,
//         "title": "Code Review Session",
//         "start_time": "2024-08-07T09:00:00Z",
//         "end_time": "2024-08-07T10:30:00Z",
//         "duration": "01:30:00",
//         "duration_seconds": 5400,
//         "duration_minutes": 90,
//         "duration_hours": 1.5,
//         "category": 3,
//         "category_display": "Development",
//         "sub_category": 7,
//         "sub_category_display": "Code Review",
//         "status": "completed",
//         "status_display": "Completed",
//         "is_voice_added": true,
//         "created_at": "2024-08-07T08:45:00Z",
//         "updated_at": "2024-08-07T10:35:00Z"
//       }
//     ]
//   }
// ]