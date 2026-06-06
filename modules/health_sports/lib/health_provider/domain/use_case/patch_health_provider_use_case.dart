import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class PatchHealthProviderParams {
  const PatchHealthProviderParams({required this.id, required this.isMain, required this.provider});

  final int id;
  final bool isMain;
  final String provider;
}

class PatchHealthProviderUseCase extends UseCase<void, PatchHealthProviderParams> {
  const PatchHealthProviderUseCase({required HealthProviderRepository repository})
      : _repository = repository;

  final HealthProviderRepository _repository;

  @override
  Future<void> makeRequest(PatchHealthProviderParams params) =>
      _repository.patchHealthProvider(id: params.id, isMain: params.isMain);
}
