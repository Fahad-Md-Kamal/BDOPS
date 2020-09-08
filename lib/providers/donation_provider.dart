import 'package:bdopsApp/services/payment_api_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

class DonationProvider extends ChangeNotifier {
  String _clientSecret;

  Future<bool> createDonationSession({@required double amount}) async {
    try {
      var response = await PaymentApiService().createPyamentSession(
        amount: amount,
      );
      _setClientSecret(response.data['client_secret']['id']);
      return true;
    } on DioError catch (e) {
      print(e.error);
      return false;
    }
  }

  void emptyData() {
    _clientSecret = null;
    notifyListeners();
  }

  void _setClientSecret(String data) {
    _clientSecret = data;
    notifyListeners();
  }

  String get getClientSecret => _clientSecret;
}
