import 'package:actions/actions.dart';

extension BalanceSubCategoryMapper on BalanceSubStatsDto {
  BalanceSubCategoryModel toEntity() {
    return BalanceSubCategoryModel(
      subcategoryId: subcategoryId,
      subcategoryName: subcategoryName,
      subcategorySlug: subcategorySlug,
      actualDuration: actualDuration,
      durationHours: durationHours,
    );
  }
}
