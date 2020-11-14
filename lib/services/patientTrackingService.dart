import 'package:bdopsApp/shared/const.dart';
import 'package:dio/dio.dart' as http_dio;
import 'package:flutter/widgets.dart';

class PatientTrackingApiService {
  http_dio.Dio _dio = http_dio.Dio();

  Future getPatientList({
    int limit,
    int offset,
  }) async {
    return await _dio.get(
      '$baseUrl/patient/list/?limit=$limit&offset=$offset',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
      ),
    );
  }

  Future getPatientDetail({@required patientId}) async {
    return await _dio.get(
      '$baseUrl/patient/detail/$patientId',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
      ),
    );
  }
}
