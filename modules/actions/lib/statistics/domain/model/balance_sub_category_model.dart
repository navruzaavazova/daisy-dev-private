class BalanceSubCategoryModel {
  const BalanceSubCategoryModel({
    required this.subcategoryId,
    required this.subcategoryName,
    required this.subcategorySlug,
    required this.actualDuration,
    required this.durationHours,
  });
  final int subcategoryId;
  final String subcategoryName;
  final String subcategorySlug;
  final String actualDuration;
  final double durationHours;
}
