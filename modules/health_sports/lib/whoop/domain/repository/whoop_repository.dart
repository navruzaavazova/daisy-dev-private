import 'package:health_sports/health_sports.dart';

abstract interface class WhoopRepository {
  Future<WhoopUrlModel> whoopUrl();
  Future<WhoopModel> whoopSync();
  Future<WhoopModel> whoopUnsync();
  Future<void> whoopDisconnect();
}
