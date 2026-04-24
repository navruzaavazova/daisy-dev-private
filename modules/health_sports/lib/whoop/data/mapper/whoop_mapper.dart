import 'package:health_sports/health_sports.dart';

extension WhoopMapper on WhoopDto {
  WhoopModel toEntity() {
    return WhoopModel(detail: detail);
  }
}
