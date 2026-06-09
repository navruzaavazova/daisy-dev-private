import 'package:health_sports/health_sports.dart';

abstract interface class GarminRepository {
  Future<GarminUrlModel> garminAuthUrl();
  Future<GarminModel> garminSync();
  Future<GarminModel> garminUnsync();
  Future<void> garminDisconnect();
}
