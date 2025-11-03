import 'package:common_base/common_base.dart';

class CreateReportUseCaseParams {
  const CreateReportUseCaseParams({
    required this.period,
  });

  final PeriodEnum period;
}
