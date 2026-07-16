import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:subscription/revenue_cat/domain/models/models.dart';
import 'package:subscription/revenue_cat/service/revenue_cat_service.dart';

class ShowPaywallUseCase extends UseCase<PaywallFlowResult, ShowPaywallParams> {
  const ShowPaywallUseCase({required RevenueCatService service})
      : _service = service;

  final RevenueCatService _service;

  @override
  FutureOr<PaywallFlowResult> makeRequest(ShowPaywallParams params) =>
      _service.presentPaywall(mode: params.mode);
}
