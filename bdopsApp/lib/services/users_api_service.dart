import 'dart:io';

import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/utils/request_header.dart';
import 'package:dio/dio.dart' as http_dio;
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserApiService extends RequestHeader {
  http_dio.Dio _dio = http_dio.Dio();

  Future<http_dio.Response> registerUser(User user) async {
    return await _dio.post(
      '$baseUrl/user/join/',
      data: {
        'email': '${user.email}',
        'nid': '${user.nid}',
        'password': '${user.password}',
      },
    );
  }

  Future<http_dio.Response> loginUser({
    required String? email,
    required String? password,
  }) async {
    return await _dio.post(
      '$baseUrl/user/login/',
      data: {
        'email': '$email',
        'password': '$password',
      },
    );
  }

  Future<http_dio.Response> getUserDetail(userId) async {
    final preferences = await SharedPreferences.getInstance();
    return await _dio.get(
      '$baseUrl/user/$userId/',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json; charset=utf-8",
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  Future<http_dio.Response> refreshToken({refreshToken}) async {
    return await _dio.post(
      '$baseUrl/user/token/refresh/',
      data: {
        'refresh': refreshToken,
      },
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
      ),
    );
  }

  Future<http_dio.Response> getAllUsers({
    int? limit,
    int? offset,
    bool? isAuthority,
    bool? isGeneralUser,
    bool? isSpecialist,
    bool? isStaff,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    return await _dio.get(
      '$baseUrl/user/list/?' +
          'is_authority=$isAuthority&is_general_user=$isGeneralUser&' +
          'is_specialist=$isSpecialist&is_staff=$isStaff&' +
          'limit=$limit&offset=$offset',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json; charset=utf-8",
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  Future<http_dio.Response> updateProfile({required User user, File? image}) async {
    final preferences = await SharedPreferences.getInstance();
    http_dio.FormData formData = http_dio.FormData.fromMap(
      {
        'username': user.username,
        'first_name': user.firstName,
        'last_name': user.lastName,
        'is_active': user.isActive,
        'is_staff': user.isStaff,
        'is_authority': user.isAuthority,
        'is_specialist': user.isSpecialist,
        'is_general_user': user.isGeneralUser,
        'image': image == null
            ? null
            : await http_dio.MultipartFile.fromFile(image.path),
      },
    );
    return await _dio.patch(
      '$baseUrl/user/${user.id}/',
      data: formData,
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }
}
