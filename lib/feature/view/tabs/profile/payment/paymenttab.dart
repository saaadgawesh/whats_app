import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:whats_app/feature/view/tabs/profile/payment/paymentmanager.dart';

class Paymenttab extends StatelessWidget {
  const Paymenttab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            return _pay();
          },
          child: Text('Pay now'),
        ),
      ),
    );
  }

  Future<void> _pay() async {
    String paymentToken = await PaymobManager().getPaymentKey(10, 'EGP');
    launchUrl(
      Uri.parse(
        'https://accept.paymob.com/api/acceptance/iframes/953902?payment_token=$paymentToken',
      ),
    );

    //from ifram paymob
  }
}
