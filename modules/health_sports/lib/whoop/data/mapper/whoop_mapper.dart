import 'package:health_sports/health_sports.dart';

extension WhoopMapper on WhoopResponseDto {
  WhoopModel toEntity() {
    return WhoopModel(detail: detail);
  }
}
