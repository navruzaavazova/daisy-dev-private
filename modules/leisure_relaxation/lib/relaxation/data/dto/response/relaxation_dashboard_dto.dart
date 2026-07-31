import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

part 'relaxation_dashboard_dto.g.dart';

@JsonSerializable(
  fieldRename: FieldRename.snake,
)
class RelaxationDashboardDto {
  const RelaxationDashboardDto({
    required this.today,
    required this.week,
    required this.month,
    this.date,
    this.recentSessions,
  });

  factory RelaxationDashboardDto.fromJson(Map<String, dynamic> json) => _$RelaxationDashboardDtoFromJson(json);

  final DateTime? date;
  final RelaxationPeriodStatsDto today;
  final RelaxationPeriodStatsDto week;
  final RelaxationPeriodStatsDto month;
  final List<RelaxationSessionDto>? recentSessions;
}
