import 'package:bdopsApp/shared/const.dart';
import 'package:dio/dio.dart' as http_dio;
import 'package:flutter/widgets.dart';

class PaymentApiService {
  http_dio.Dio _dio = http_dio.Dio();

  Future<http_dio.Response> createPyamentSession({
    @required double amount,
    @required String donatorName,
  }) async {
    return await _dio.post(
      '$baseUrl/donation/',
      data: {
        'amount': amount,
        'donated_by': donatorName,
      },
    );
  }

  Future<http_dio.Response> storeDonationData({
    @required donator,
    @required donatedAmount,
  }) {
    print('Form Service');
    print(donator);
    print(donatedAmount);
  }
}
