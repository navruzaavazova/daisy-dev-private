import 'package:actions/actions.dart';
import 'package:health_sports/health_sports.dart';

abstract interface class HealthRecordsRepository {
  Future<HealthRecordModel> create(CreateHealthRecordUseCaseParams params);
  Future<HealthRecordModel> getInfo({
    required IdHealthRecordUseCaseParams params,
  });
  Future<HealthRecordModel> edit({
    required EditHealthRecordUseCaseParams params,
  });

  Future<List<HealthRecordModel>?> getList({
    HealthRecordQueryUseCaseParams? query,
  });
  Future<void> delete({required IdHealthRecordUseCaseParams params});

  Future<void> createActivity(ActivityUseCaseParams params);
}
