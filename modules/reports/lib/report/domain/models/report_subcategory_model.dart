class ReportSubcategoryModel {
  const ReportSubcategoryModel({
    required this.subcategoryId,
    required this.subcategoryName,
    required this.subcategorySlug,
    required this.actualHours,
    required this.distributionPercentage,
  });

  final int subcategoryId;
  final String subcategoryName;
  final String subcategorySlug;
  final num actualHours;
  final num distributionPercentage;
}
