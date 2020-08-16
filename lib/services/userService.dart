import 'dart:io';
import 'package:bdopsApp/models/user.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../shared/const.dart';

class ApIService {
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
    ).timeout(Duration(seconds: 30));
  }

// Add Request Header
  Future<http.Response> getAUser(userId) async {
    return await http
        .get('$baseUrl/user/$userId/')
        .timeout(Duration(seconds: 30));
  }

// Add Request Header
  Future<http.Response> getAllUsers() async {
    return await http.get('$baseUrl/user/list/').timeout(Duration(seconds: 30));
  }

  Future<http.Response> registerUser(User user) async {
    return await http.post(
      '$baseUrl/user/join/',
      body: {
        'email': '${user.email}',
        'nid': '${user.nid}',
        'password': '${user.password}',
      },
    ).timeout(Duration(seconds: 30));
  }

// Add Request Header
  Future<http.StreamedResponse> updateProfile({User user, File image}) async {
    final uri = Uri.parse('$baseUrl/user/${user.id}/');
    var request = http.MultipartRequest('PUT', uri);
    request.fields['username'] = user.username;
    request.fields['first_name'] = user.firstName;
    request.fields['last_name'] = user.lastName;
    if (image != null) {
      var pic = await http.MultipartFile.fromPath('image', image.path);
      request.files.add(pic);
    }
    return await request.send().timeout(Duration(seconds: 30));
  }

// Add Request Header
  Future<http.Response> updateUserDetail({User user}) async {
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
    ).timeout(Duration(seconds: 30));
  }
}
