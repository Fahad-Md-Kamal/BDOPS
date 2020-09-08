import 'dart:async';
import 'dart:convert';

import 'package:bdopsApp/providers/donation_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DonationFormView extends StatefulWidget {
  static const viewName = 'DonationFormView';

  @override
  _DonationFormViewState createState() => _DonationFormViewState();
}

class _DonationFormViewState extends State<DonationFormView> {
  GlobalKey<FormState> _formKey = GlobalKey();
  WebViewController _controller;
  double _amount;
  var _clientSecret;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<DonationProvider>().emptyData());
  }

  @override
  Widget build(BuildContext context) {
    var dataProvider = Provider.of<DonationProvider>(context);

    if (dataProvider.getClientSecret != null) {
      _clientSecret = dataProvider.getClientSecret;
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(),
      drawer: AppSideNav(),
      body: _clientSecret == null
          ? ListView(
              padding: const EdgeInsets.all(20),
              children: <Widget>[
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration:
                            InputDecoration(labelText: 'Amount to donate'),
                        onSaved: (newValue) {
                          _amount = double.parse(newValue);
                        },
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          return value.isEmpty
                              ? 'Please enter the amount to donate'
                              : null;
                        },
                      )
                    ],
                  ),
                ),
                RaisedButton(
                  onPressed: () async {
                    if (_formKey.currentState.validate()) {
                      _formKey.currentState.save();
                      dataProvider.createDonationSession(
                        amount: _amount,
                      );
                    }
                  },
                  child: Text('data'),
                ),
              ],
            )
          : WebView(
              initialUrl: initialUrl,
              javascriptMode: JavascriptMode.unrestricted,
              onWebViewCreated: (controller) => _controller = controller,
              onPageFinished: (String url) {
                if (url == initialUrl) {
                  _redirectToStripe();
                }
              },
              navigationDelegate: (NavigationRequest request) {
                if (request.url.startsWith('https://success.com')) {
                  // Navigator.pop(context);
                  print(request.url);
                } else if (request.url.startsWith('https://cancel.com')) {
                  print('Failed');
                }
                return NavigationDecision.navigate;
              },
            ),
    );
  }

  void _redirectToStripe() {
    final redirectToCheckoutJs = '''
      var stripe = Stripe(\'$stripeKey\');
          
      stripe.redirectToCheckout({
        sessionId: '$_clientSecret'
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
Hello Webview
Hello Webview
</body>
</html>
''';
