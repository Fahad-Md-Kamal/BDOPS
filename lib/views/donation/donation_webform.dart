import 'dart:async';
import 'dart:convert';

import 'package:bdopsApp/providers/donation_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

WebViewController _controller;

class DonationWebView extends StatelessWidget {
  static const viewName = 'DonationWebView';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(),
      body: Consumer<DonationProvider>(
        builder: (_, donationProvider, __) {
          return WebView(
            initialUrl: initialUrl,
            javascriptMode: JavascriptMode.unrestricted,
            onWebViewCreated: (controller) => _controller = controller,
            onPageFinished: (String url) {
              if (url == initialUrl) {
                _redirectToStripe(
                  sessionId: donationProvider.getClientSecret,
                  stripApiKey: stripeKey,
                );
              }
            },
            navigationDelegate: (NavigationRequest request) {
              if (request.url.startsWith('https://success.com')) {
                donationProvider.storeDonationData();
                Navigator.pop(context);
              } else if (request.url.startsWith('https://cancel.com')) {
                Navigator.pop(context);
              }
              return NavigationDecision.navigate;
            },
          );
        },
      ),
    );
  }

  void _redirectToStripe({
    @required stripApiKey,
    @required sessionId,
  }) {
    final redirectToCheckoutJs = '''
      var stripe = Stripe(\'$stripeKey\');
          
      stripe.redirectToCheckout({
        sessionId: '$sessionId'
      }).then(function (result) {
        result.error.message = 'Error'
      });
      ''';
    _controller.evaluateJavascript(
      redirectToCheckoutJs,
    );
  }

  String get initialUrl =>
      'data:text/html;base64,${base64Encode(Utf8Encoder().convert(kStripeHtmlPage))}';
}

const kStripeHtmlPage = '''
<!DOCTYPE html>
<html>
<script src="https://js.stripe.com/v3/"></script>
<head><title>Stripe checkout</title></head>
<body>
Please wait .... <br>
Rediracting To Donation Form
</body>
</html>
''';
