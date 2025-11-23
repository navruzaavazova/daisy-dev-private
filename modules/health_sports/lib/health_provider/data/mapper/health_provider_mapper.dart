import 'package:health_sports/health_sports.dart';

extension HealthProviderMapper on HealthProviderResponseDto {
  HealthProviderModel toEntity() {
    return HealthProviderModel(
      id: id,
      provider: provider,
      providerDisplay: providerDisplay,
      isMain: isMain,
      isSynced: isSynced,
      syncedAt: syncedAt,
      lastSyncedAt: lastSyncedAt,
      createdAt: createdAt,
    );
  }
}
