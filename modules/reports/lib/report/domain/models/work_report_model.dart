/// Блок «Work»: выполнение задач за период.
///
/// Все три поля не nullable: бэкенд на пустом периоде отдаёт нули, а не `null`,
/// так что «нет задач» — это честный `0`, а не отсутствие данных.
class WorkReportModel {
  const WorkReportModel({
    required this.completionPercentage,
    required this.plannedCount,
    required this.completedCount,
  });

  final double completionPercentage;
  final int plannedCount;
  final int completedCount;
}
