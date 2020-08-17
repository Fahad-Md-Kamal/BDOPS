import 'dart:io';
import 'package:bdopsApp/models/user.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../shared/const.dart';

class ApIService {
  // Map<String, String> header() async {
  //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  //   String token = sharedPreferences.getString('accessToken');

  //   return {
  //     'Contet-type': 'application/json',
  //     'Authorization': 'Bearer $token',
  //   };
  // }

  Future<http.Response> loginUser({
    @required String email,
    @required String password,
  }) async {
    return await http.post(
      '$baseUrl/user/login/',
      body: {
        'email': '$email',
        'password': '$password',
      },
    ).timeout(Duration(seconds: 10));
  }

  Future<String> getaccessToken() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getString('accessToken');
  }

// Add Request Header
  Future<http.Response> getAUser(userId) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('accessToken');

    return await http.get(
      '$baseUrl/user/$userId/',
      headers: {
        'Contet-type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 30));
  }

// Add Request Header
  Future<http.Response> getAllUsers() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('accessToken');
    return await http.get(
      '$baseUrl/user/list/',
      headers: {
        'Contet-type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 30));
  }

  Future<http.Response> registerUser(User user) async {
    return await http.post(
      '$baseUrl/user/join/',
      body: {
        'email': '${user.email}',
        'nid': '${user.nid}',
        'password': '${user.password}',
      },
    ).timeout(Duration(seconds: 5));
  }

// Add Request Header

  Future<http.StreamedResponse> updateProfile({User user, File image}) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('accessToken');

    final uri = Uri.parse('$baseUrl/user/${user.id}/');
    var request = http.MultipartRequest('PUT', uri);

    request.fields['username'] = user.username;
    request.fields['first_name'] = user.firstName;
    request.fields['last_name'] = user.lastName;
    request.headers['Authorization'] = 'Bearer $token';

    if (image != null) {
      var pic = await http.MultipartFile.fromPath('image', image.path);
      request.files.add(pic);
    }

    return await request.send().timeout(Duration(seconds: 30));
  }

// Add Request Header
  Future<http.Response> updateUserDetail({User user}) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('accessToken');
    return await http.patch(
      '$baseUrl/user/${user.id}/',
      body: {
        'username': '${user.username}',
        'first_name': '${user.firstName}',
        'last_name': '${user.lastName}',
        'is_active': '${user.isActive}',
        'is_staff': '${user.isStaff}',
        'is_authority': '${user.isAuthority}',
        'is_specialist': '${user.isSpecialist}',
        'is_general_user': '${user.isGeneralUser}',
      },
      headers: {
        'Contet-type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(Duration(seconds: 30));
  }
}
