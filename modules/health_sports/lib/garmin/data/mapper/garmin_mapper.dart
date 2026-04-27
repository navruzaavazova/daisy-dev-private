import 'package:health_sports/health_sports.dart';

extension GarminMapper on GarminDto {
  GarminModel toEntity() {
    return GarminModel(
      detail: detail,
    );
  }
}
