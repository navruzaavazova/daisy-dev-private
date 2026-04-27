import 'package:health_sports/health_sports.dart';

extension GarminUrlMapper on GarminUrlDto {
  GarminUrlModel toEntity() {
    return GarminUrlModel(
      url: url,
    );
  }
}
