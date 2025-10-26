import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:network/network.dart';

class PaymentService {
  /// Google/Apple Pay → pm.id
  Future<String?> platformPayResult(Map<String, dynamic> paymentResult) async {
    try {
      final tokenData =
          await Stripe.instance.createApplePayToken(paymentResult);
      final params = PaymentMethodParams.cardFromToken(
        paymentMethodData: PaymentMethodDataCardFromToken(
          token: tokenData.id,
        ),
      );

      final pm = await Stripe.instance.createPaymentMethod(
        params: params,
      );
      return pm.id;
    } catch (e) {
      CustomFailure(title: "$e");
    }
    return null;
  }

  /// CardField → pm.id
  Future<String?> createPaymentMethodFromCard({String? email}) async {
    try {
      final pm = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(
            billingDetails: BillingDetails(email: email),
          ),
        ),
      );
      return pm.id;
    } catch (e) {
      CustomFailure(title: '$e');
    }
    return null;
  }
}
