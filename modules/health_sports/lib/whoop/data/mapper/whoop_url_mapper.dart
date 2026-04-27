import 'package:health_sports/health_sports.dart';

extension WhoopUrlMapper on WhoopUrlDto {
  WhoopUrlModel toEntity() {
    return WhoopUrlModel(
      url: url,
    );
  }
}
