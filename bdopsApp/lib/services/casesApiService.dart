import 'dart:io';

import 'package:bdopsApp/models/CasesModels.dart';
import 'package:bdopsApp/providers/casesProvider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:dio/dio.dart' as http_dio;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CasesApiService {
  http_dio.Dio _dio = http_dio.Dio();

  // GET: get all Cases
  Future<http_dio.Response> getAllCases({
    int limit,
    int offset,
    bool isSolved,
    bool isApproved,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return await _dio.get(
      '$baseUrl/case/?is_solved=$isSolved&is_approved=$isApproved',
    );
  }
  // ?is_solved=true&is_approved=false

  Future<http_dio.Response> getACases({
    int caseId,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return await _dio.get(
      '$baseUrl/case/',
    );
  }

  // POST: Image to check
  Future<http_dio.Response> checkImage({@required File image}) async {
    final preferences = await SharedPreferences.getInstance();
    http_dio.FormData formData = http_dio.FormData.fromMap(
      {
        'image': await http_dio.MultipartFile.fromFile(image.path),
      },
    );
    return await _dio.post(
      '$baseUrl/case/check-image/',
      data: formData,
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  // POST: Case to Store

  Future<http_dio.Response> postNewCase(
      {@required CaseDetail caseDetail}) async {
    final preferences = await SharedPreferences.getInstance();
    return await _dio.post(
      '$baseUrl/case/',
      data: {
        "detected_image": caseDetail.checkedImage.id,
        "lat": caseDetail.lat,
        "lng": caseDetail.lng,
      },
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  // GET: get single single case

  Future<http_dio.Response> updateCase({
    @required CaseDetail caseObject,
    @required changeState,
  }) async {
    final preferences = await SharedPreferences.getInstance();

    return await _dio.patch(
      '$baseUrl/case/${caseObject.id}/',
      data: {
        'is_solved': changeState == CaseState.Solved
            ? !caseObject.isSolved
            : caseObject.isSolved,
        'is_approved': changeState == CaseState.Approve
            ? !caseObject.isApproved
            : caseObject.isApproved,
      },
      // options: http_dio.Options(
      //   responseType: http_dio.ResponseType.json,
      //   headers: {
      //     'authorization': 'Bearer ${preferences.getString('accessToken')}',
      //   },
      // ),
    );
  }

  Future<http_dio.Response> getChartData() async {
    return await _dio.get('$baseUrl/case/chart-data/');
  }
}
