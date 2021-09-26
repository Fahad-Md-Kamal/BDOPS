import 'package:bdopsApp/shared/const.dart';
import 'package:dio/dio.dart' as http_dio;
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PatientTrackingApiService {
  http_dio.Dio _dio = http_dio.Dio();

  Future getPatientList({
    int? limit,
    int? offset,
  }) async {
    return await _dio.get(
      '$baseUrl/patient/list/?limit=$limit&offset=$offset',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
      ),
    );
  }

  Future getPatientDetail({required patientId}) async {
    return await _dio.get(
      '$baseUrl/patient/detail/$patientId',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
      ),
    );
  }

  Future<http_dio.Response> createPatientData({
    required String? patientName,
    required DateTime? patientDoB,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    http_dio.FormData formData = http_dio.FormData.fromMap(
      {
        "name": patientName,
        "date_of_birth": patientDoB,
      },
    );

    return await _dio.post(
      '$baseUrl/patient/create/',
      data: formData,
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  Future<http_dio.Response> removePatientData({
    required int? patientId,
  }) async {
    final preferences = await SharedPreferences.getInstance();

    return await _dio.delete(
      '$baseUrl/patient/detail/$patientId/',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  Future<http_dio.Response> storeWarnedAreas({
    required int? patientId,
    required double lat,
    required double lng,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    http_dio.FormData formData = http_dio.FormData.fromMap(
      {
        "patient": patientId,
        "lat": lat,
        "lng": lng,
      },
    );

    return await _dio.post(
      '$baseUrl/patient/warned-area/create/',
      data: formData,
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  Future getWarnedAreaList({
    int? limit,
    int? offset,
  }) async {
    return await _dio.get(
      '$baseUrl/patient/warned-area/list/?limit=$limit&offset=$offset',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
      ),
    );
  }
}
