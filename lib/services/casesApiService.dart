import 'dart:io';

import 'package:bdopsApp/shared/const.dart';
import 'package:dio/dio.dart' as http_dio;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CasesApiService {
  http_dio.Dio _dio = http_dio.Dio();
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
  // GET: get all Cases
  // GET: get single single case
}
