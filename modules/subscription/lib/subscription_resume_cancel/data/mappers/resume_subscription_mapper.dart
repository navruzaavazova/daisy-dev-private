import 'package:subscription/subscription.dart';

extension ResumeSubscriptionMapper on ResumeSubscriptionResponseDto {
  ResumeSubscriptionModel toEntity() {
    return ResumeSubscriptionModel(
      detail: detail,
      status: status,
    );
  }
}
