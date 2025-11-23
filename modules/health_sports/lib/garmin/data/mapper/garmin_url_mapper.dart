import 'package:health_sports/health_sports.dart';

extension GarminUrlMapper on GarminUrlResponseDto {
  GarminUrlModel toEntity() {
    return GarminUrlModel(
      url: url,
    );
  }
}
