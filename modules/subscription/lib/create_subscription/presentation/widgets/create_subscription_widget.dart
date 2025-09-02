import 'dart:convert';
import 'dart:io';

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:pay/pay.dart';
import 'package:subscription/subscription.dart';

class CreateSubscriptionWidget extends StatefulWidget {
  const CreateSubscriptionWidget({
    super.key,
    this.module = const CreateSubscriptionDiModule(),
    this.amount,
  });

  final int? amount;

  final CreateSubscriptionDiModule module;

  @override
  State<CreateSubscriptionWidget> createState() =>
      _CreateSubscriptionWidgetState();
}

class _CreateSubscriptionWidgetState extends State<CreateSubscriptionWidget> {
  @override
  void initState() {
    super.initState();

      Stripe.publishableKey = stripePublishableKey;
    // Stripe.merchantIdentifier = merchantId;
    applySet();
  }

  Future<void> applySet() async {
    await Stripe.instance.applySettings();
  }



  final cfg = PaymentConfiguration.fromJsonString(
    jsonEncode(
      {
        "provider": "apple_pay",
        "data": {
          "merchantIdentifier": "merchant.daisyai",
          "displayName": "Your App",
          "merchantCapabilities": ["3DS", "debit", "credit"],
          "supportedNetworks": ["visa", "masterCard", "amex"],
          "countryCode": "US",
          "currencyCode": "USD"
        }
      },
    ),
  );
  final googleJson = PaymentConfiguration.fromJsonString(
    jsonEncode(
      {
        "provider": "google_pay",
        "data": {
          "environment": "TEST",
          "apiVersion": 2,
          "apiVersionMinor": 0,
          "merchantInfo": {"merchantName": "Daisy AI"},
          "allowedPaymentMethods": [
            {
              "type": "CARD",
              "parameters": {
                "allowedAuthMethods": ["PAN_ONLY", "CRYPTOGRAM_3DS"],
                "allowedCardNetworks": ["VISA", "MASTERCARD"]
              },
              "tokenizationSpecification": {
                "type": "PAYMENT_GATEWAY",
                "parameters": {
                  "gateway": "stripe",
                  "stripe:version": stripeAPIVersion,
                  "stripe:publishableKey": stripePublishableKey
                }
              }
            }
          ]
        }
      },
    ),
  );

  PaymentMethod? applePay() {
    PaymentMethod? paymentMethod;
    ApplePayButton(
      paymentConfiguration: cfg,
      paymentItems: [
        PaymentItem(
          label: 'Premium Monthly',
          amount: '5',
          status: PaymentItemStatus.final_price,
        ),
      ],
      onPaymentResult: (result) async {
        // 1) Достаём токен из результата (унифицированно для pay):
        final token = _extractWalletToken(result); // см. функцию ниже
        if (token == null)
          throw Exception('Не удалось получить Apple Pay token');

        // 2) Делаем pm в Stripe
        final pm = await Stripe.instance.createPaymentMethod(
          params: PaymentMethodParams.cardFromToken(
              paymentMethodData: PaymentMethodDataCardFromToken(token: token)),
        );
        paymentMethod = pm;

        context.read<CreateSubscriptionBloc>().add(
              GetUserPaymentSecretsEvent(
                paymentMethodId: '$pm',
              ),
            );
      },
      onError: (err) {
        Text('Kher');
        // обработка ошибок Apple Pay
      },
    );
    if (paymentMethod != null) {
      return paymentMethod;
    }
    return null;
  }

  PaymentMethod? googlePay() {
    PaymentMethod? paymentMethod;
    GooglePayButton(
      paymentConfiguration: googleJson,
      paymentItems: [
        PaymentItem(
          label: 'Premium Monthly',
          amount: '9.99',
          status: PaymentItemStatus.final_price,
        ),
      ],
      onPaymentResult: (result) async {
        // 1) Достаём токен из результата (унифицированно для pay):
        final token = _extractWalletToken(result); // см. функцию ниже
        if (token == null)
          throw Exception('Не удалось получить Apple Pay token');

        // 2) Делаем pm в Stripe
        final pm = await Stripe.instance.createPaymentMethod(
          params: PaymentMethodParams.cardFromToken(
              paymentMethodData: PaymentMethodDataCardFromToken(token: token)),
        );
        paymentMethod = pm;

        context.read<CreateSubscriptionBloc>().add(
              GetUserPaymentSecretsEvent(
                paymentMethodId: '$pm',
              ),
            );
      },
      onError: (err) {
        Text('Kher');
        // обработка ошибок Apple Pay
      },
    );
    if (paymentMethod != null) {
      return paymentMethod;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer<CreateSubscriptionBloc>(
          create: (context) => widget.module.get<CreateSubscriptionBloc>(),
          builder: (_, bloc) {
            return BlocProvider<CreateSubscriptionBloc>(
              create: (_) => bloc,
              child:
                  BlocBuilder<CreateSubscriptionBloc, CreateSubscriptionState>(
                builder: (context, state) {
                  return CustomButton(
                    onPressed: () {
                      if (Platform.isAndroid) {
                        final pm = googlePay();
                        context.read<CreateSubscriptionBloc>().add(
                              GetUserPaymentSecretsEvent(
                                paymentMethodId: pm.toString(),
                              ),
                            );
                      }
                    },
                    borderRadius: 15.r,
                    buttonColor: color.button.bgPrimary,
                    height: 48.h,
                    isLoading: state.status.isLoading,
                    width: double.infinity,
                    child: Text(
                      '${locale.subscribeFor}\$${widget.amount ?? '5'}',
                      style: textStyle.body.mBody20.copyWith(
                        color: color.textColors.textWarmBlack,
                      ),
                    ),
                  );
                },
              ),
            );
          }),
    );
  }

  String? _extractWalletToken(Map<String, dynamic> result) {
    // Основной путь (унифицирован пакетом `pay`)
    final t = result['paymentMethodData']?['tokenizationData']?['token'];
    if (t is String && t.isNotEmpty) return t;

    // Альтернативы встречаются реже:
    final alt1 = result['token'];
    if (alt1 is String && alt1.isNotEmpty) return alt1;

    final alt2 = result['paymentData'];
    if (alt2 is String && alt2.isNotEmpty) return alt2;

    return null;
  }
}
