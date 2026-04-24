import 'package:actions/actions.dart';

extension BalanceRootMapper on BalanceRootStatsDto {
  BalanceRootModel toEntity() {
    return BalanceRootModel(
      period: period,
      data: data.map((e) => e.toEntity()).toList(),
    );
  }
}
