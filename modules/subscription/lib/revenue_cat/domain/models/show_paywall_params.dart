import 'package:subscription/revenue_cat/domain/models/paywall_presentation_mode.dart';

class ShowPaywallParams {
  const ShowPaywallParams({
    this.mode = PaywallPresentationMode.ifNeeded,
  });

  final PaywallPresentationMode mode;
}
