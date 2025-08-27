// import 'package:dio/dio.dart';
// import 'package:whats_app/feature/view/tabs/profile/payment/constant.dart';

// class PaymobManager {
//   final Dio _dio = Dio();

//   Future<String> getPaymentKey(int amount, String currency) async {
//     try {
//       // 1. Get authentication token
//       String authenticationToken = await _getAuthenticationToken();

//       // 2. Get order id
//       int orderId = await _getOrderId(
//         (amount * 100).toString(),
//         currency,
//         authenticationToken,
//       );

//       // 3. Get payment key
//       String paymentKey = await _getPaymentKey(
//         (amount * 100).toString(),
//         currency,
//         authenticationToken,
//         orderId,
//       );

//       return paymentKey;
//     } catch (e) {
//       print(
//         'errorrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr $e',
//       );
//       return '';
//     }
//   }

//   // 1. Get Authentication Token
//   Future<String> _getAuthenticationToken() async {
//     final Response response = await _dio.post(
//       'https://accept.paymob.com/api/auth/tokens',
//       data: {'api_key': apimanager.apikey},
//     );
//     return response.data['token'];
//   }

//   // 2. Get Order Id
//   Future<int> _getOrderId(
//     String amount,
//     String currency,
//     String authenticationToken,
//   ) async {
//     final Response response = await _dio.post(
//       'https://accept.paymob.com/api/acceptance/orders',
//       data: {
//         'auth_token': authenticationToken,
//         'amount_cents': amount,
//         'currency': currency,
//         'delivery_needed': false,
//         'items': [],
//       },
//     );
//     return response.data['id'];
//   }

//   // 3. Get Payment Key
//   Future<String> _getPaymentKey(
//     String amount,
//     String currency,
//     String authenticationToken,
//     int orderId,
//   ) async {
//     final Response response = await _dio.post(
//       'https://accept.paymob.com/api/acceptance/payment_keys',
//       data: {
//         'auth_token': authenticationToken,
//         'integration_id': apimanager.paymentonlineid,
//         'order_id': orderId,
//         'amount_cents': amount,
//         'currency': currency,
//         'lock_order_when_paid': false,
//         "billing_data": {
//           "first_name": "Clifford",
//           "last_name": "Nicolas",
//           "email": "claudette09@exa.com",
//           "phone_number": "+201234567890",
//           "apartment": "NA",
//           "floor": "NA",
//           "street": "NA",
//           "building": "NA",
//           "shipping_method": "NA",
//           "postal_code": "NA",
//           "city": "Cairo",
//           "country": "EG",
//           "state": "NA",
//         },
//       },
//     );
//     return response.data['token']; // الصحيح هو 'token' مش 'id'
//   }
// }

import 'package:dio/dio.dart';
import 'package:whats_app/feature/view/tabs/profile/payment/constant.dart';

class PaymobManager {
  final Dio _dio = Dio();

  /// الخطوة الرئيسية: تجيب Payment Key
  Future<String> getPaymentKey(int amount, String currency) async {
    try {
      // 1️⃣ Authentication Token
      String authenticationToken = await _getAuthenticationToken();

      // 2️⃣ Create Order
      int orderId = await _getOrderId(
        (amount * 100).toString(), // amount_cents
        currency,
        authenticationToken,
      );

      // 3️⃣ Payment Key
      String paymentKey = await _getPaymentKey(
        (amount * 100).toString(),
        currency,
        authenticationToken,
        orderId,
      );

      return paymentKey;
    } catch (e) {
      print('❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌❌ $e');
      return '';
    }
  }

  // 1️⃣ Get Authentication Token
  Future<String> _getAuthenticationToken() async {
    final Response response = await _dio.post(
      'https://accept.paymob.com/api/auth/tokens',
      data: {
        'api_key': apimanager.apikey, // موجود في constant.dart
      },
    );
    return response.data['token'];
  }

  // 2️⃣ Create Order
  Future<int> _getOrderId(
    String amount,
    String currency,
    String authenticationToken,
  ) async {
    final Response response = await _dio.post(
      'https://accept.paymob.com/api/ecommerce/orders', // الرابط الصحيح
      data: {
        'auth_token': authenticationToken,
        'amount_cents': amount,
        'currency': currency,
        'delivery_needed': false,
        'items': [],
      },
    );
    return response.data['id'];
  }

  // 3️⃣ Get Payment Key
  Future<String> _getPaymentKey(
    String amount,
    String currency,
    String authenticationToken,
    int orderId,
  ) async {
    final Response response = await _dio.post(
      'https://accept.paymob.com/api/acceptance/payment_keys',
      data: {
        'auth_token': authenticationToken,
        'integration_id': apimanager.paymentonlineid, // من Paymob Dashboard
        'order_id': orderId,
        'amount_cents': amount,
        'currency': currency,
        'lock_order_when_paid': false,
        "billing_data": {
          "first_name": "Test",
          "last_name": "User",
          "email": "test@test.com",
          "phone_number": "+201234567890",
          "apartment": "NA",
          "floor": "NA",
          "street": "NA",
          "building": "NA",
          "shipping_method": "NA",
          "postal_code": "NA",
          "city": "Cairo",
          "country": "EG",
          "state": "NA",
        },
      },
    );
    return response.data['token']; // هنا بيرجع payment_key
  }
}
