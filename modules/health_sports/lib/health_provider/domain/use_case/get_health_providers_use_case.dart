import 'package:common_base/common_base.dart';
import 'package:health_sports/health_sports.dart';

class GetHealthProvidersUseCase
    extends UseCase<List<HealthProviderModel>, NoParams> {
  const GetHealthProvidersUseCase({
    required HealthProviderRepository repository,
  }) : _repository = repository;
  final HealthProviderRepository _repository;
  @override
  Future<List<HealthProviderModel>> makeRequest(NoParams params) {
    return _repository.getHealthProviders();
  }
}
