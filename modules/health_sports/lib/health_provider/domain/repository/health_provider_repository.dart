import 'package:health_sports/health_sports.dart';

abstract interface class HealthProviderRepository {
  Future<List<HealthProviderModel>> getHealthProviders();
  Future<void> patchHealthProvider({required int id, required bool isMain});
}
