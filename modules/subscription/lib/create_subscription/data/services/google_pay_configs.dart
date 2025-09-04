  import 'package:common_base/common_base.dart';

const gPayJson = {
    "provider": "google_pay",
    "data": {
      "environment": "TEST",
      "apiVersion": 2,
      "apiVersionMinor": 0,
      "allowedPaymentMethods": [
        {
          "type": "CARD",
          "tokenizationSpecification": {
            "type": "PAYMENT_GATEWAY",
            "parameters": {
              "gateway": "stripe",
              "stripe:version": stripeAPIVersion,
              "stripe:publishableKey": stripePublishableKey
            }
          },
          "parameters": {
            "allowedCardNetworks": ["VISA", "MASTERCARD"],
            "allowedAuthMethods": ["PAN_ONLY", "CRYPTOGRAM_3DS"],
            "billingAddressRequired": false,
            "billingAddressParameters": {
              "format": "FULL",
              "phoneNumberRequired": false
            }
          }
        }
      ],
      "transactionInfo": {"countryCode": "US", "currencyCode": "USD"}
    }
  };