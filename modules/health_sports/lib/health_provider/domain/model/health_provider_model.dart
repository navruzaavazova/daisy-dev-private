class HealthProviderModel {
  const HealthProviderModel({
    required this.id,
    required this.provider,
    required this.providerDisplay,
    required this.isMain,
    required this.isSynced,
    required this.syncedAt,
    required this.lastSyncedAt,
    required this.createdAt,
  });
  final int id;
  final String provider;
  final String providerDisplay;
  final bool isMain;
  final bool isSynced;
  final DateTime? syncedAt;
  final DateTime? lastSyncedAt;
  final DateTime? createdAt;
}
