import 'package:actions/actions.dart';

class BalanceRootModel {
  const BalanceRootModel({
    required this.period,
    required this.data,
  });
  final String period;
  final List<BalanceStatsResponseModel> data;
}
