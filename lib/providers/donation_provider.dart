import 'package:bdopsApp/services/payment_api_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

class DonationProvider extends ChangeNotifier {
  String _sessionId;
  dynamic _sessionResponse;

  Future<bool> createDonationSession({
    @required double amount,
    @required String donatorName,
  }) async {
    try {
      var response = await PaymentApiService().createPyamentSession(
        amount: amount * 100,
        donatorName: donatorName,
      );

      _setSessionResponse(response.data);
      _setClientSecret(response.data['client_session']['id']);

      return true;
    } on DioError catch (e) {
      print(e.error);
      return false;
    }
  }

  Future<bool> storeDonationData() async {
    await PaymentApiService().storeDonationData(
      donator: _sessionResponse['donated_by'],
      donatedAmount: _sessionResponse['amount'] / 100,
    );
  }

  void emptyData() {
    _sessionId = null;
    notifyListeners();
  }

  void _setSessionResponse(data) {
    _sessionResponse = data;
  }

  void _setClientSecret(String data) {
    _sessionId = data;
    notifyListeners();
  }

  String get getClientSecret => _sessionId;
  dynamic get getSessonResponse => _sessionResponse;
}
