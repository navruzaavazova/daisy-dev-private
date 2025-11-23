import 'package:health_sports/health_sports.dart';

extension GarminMapper on GarminResponseDto {
  GarminModel toEntity() {
    return GarminModel(
      detail: detail,
    );
  }
}
