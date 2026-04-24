import 'package:subscription/subscription.dart';

extension ResumeSubscriptionMapper on ResumeSubscriptionDto {
  ResumeSubscriptionModel toEntity() {
    return ResumeSubscriptionModel(
      detail: detail,
      status: status,
    );
  }
}
