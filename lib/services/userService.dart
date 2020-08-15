import 'dart:io';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/user_provider.dart';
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
    );
  }

  Future<http.Response> getAUser(userId) async {
    return await http.get(
      '$baseUrl/user/$userId/',
    );
  }

  Future<http.Response> getAllUsers() async {
    return await http.get('$baseUrl/user/list/');
  }

  Future<http.Response> registerUser(User user) async {
    return await http.post(
      '$baseUrl/user/join/',
      body: {
        'email': '${user.email}',
        'nid': '${user.nid}',
        'password': '${user.password}',
      },
    );
  }

  Future<http.StreamedResponse> updateProfile(User user, File image) async {
    final uri = Uri.parse('$baseUrl/user/${user.id}/');
    var request = http.MultipartRequest('PUT', uri);
    request.fields['username'] = user.username;
    request.fields['first_name'] = user.firstName;
    request.fields['last_name'] = user.lastName;
    if (image != null) {
      var pic = await http.MultipartFile.fromPath('image', image.path);
      request.files.add(pic);
    }
    return await request.send();
  }
}
