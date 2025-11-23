import 'package:health_sports/health_sports.dart';

extension WhoopUrlMapper on WhoopUrlResponseDto {
  WhoopUrlModel toEntity() {
    return WhoopUrlModel(
      url: url,
    );
  }
}
