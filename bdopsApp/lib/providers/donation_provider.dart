import 'package:bdopsApp/models/donation.dart';
import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/services/payment_api_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

class DonationProvider extends ChangeNotifier {
  Pagination _donationPagination = Pagination();
  List<Donation> _donationList = List<Donation>();
  String _sessionId;
  String _message;
  dynamic _sessionResponse;

  Future<bool> fetchDonationList({
    int limit,
    int offset,
  }) async {
    try {
      var response = await PaymentApiService().getDonationList(
        limit: limit,
        offset: offset,
      );
      _setPagination(Pagination.fromJson(response.data));
      for (var donation in response.data['results']) {
        _setDonationList(Donation.fromJson(donation));
      }
      return true;
    } on DioError catch (_) {
      _setMessage("Sorry, Could not complete the action");
      return false;
    }
  }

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
      _setMessage("Sorry, Could not complete the action");
      return false;
    }
  }

  Future<bool> storeDonationData() async {
    try {
      var response = await PaymentApiService().storeDonationData(
        donator: _sessionResponse['donated_by'],
        donatedAmount: _sessionResponse['amount'] / 100,
      );

      _addToDonationList(Donation.fromJson(response.data));
      return true;
    } on DioError catch (e) {
      _setMessage("Sorry, Could not complete the action");
      return false;
    }
  }

  void emptyData() {
    _donationList = [];
    _donationPagination = null;
    _sessionId = null;
    notifyListeners();
  }

  void _setPagination(value) {
    _donationPagination = value;
    notifyListeners();
  }

  void _setDonationList(value) {
    _donationList.add(value);
    notifyListeners();
  }

  void _addToDonationList(value) {
    _donationList.insert(0, value);
    notifyListeners();
  }

  void _setSessionResponse(data) {
    _sessionResponse = data;
  }

  void _setClientSecret(String data) {
    _sessionId = data;
    notifyListeners();
  }

  void _setMessage(data) {
    _message = data;
    notifyListeners();
  }

  Pagination get getDonationPagination => _donationPagination;
  String get getClientSecret => _sessionId;
  String get getMessage => _message;
  dynamic get getSessonResponse => _sessionResponse;
  List<Donation> get getDonationList => _donationList;
}
