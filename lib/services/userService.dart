import 'package:bdopsApp/models/user.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String url = 'http://192.168.0.100:8000';

class AuthService {
  Future<http.Response> loginUser({
    @required String email,
    @required String password,
  }) async {
    return await http.post(
      '$url/user/login/',
      body: {
        'email': '$email',
        'password': '$password',
      },
    );
  }

  Future<http.Response> getAUser(userId) async {
    return await http.get(
      '$url/user/$userId/',
    );
  }

  Future<http.Response> getAllUsers() async {
    return await http.get('$url/user/list/');
  }

  Future<http.Response> registerUser(User user) async {
    return await http.post(
      '$url/user/join/',
      body: {
        'email': '${user.email}',
        'nid': '${user.nid}',
        'password': '${user.password}',
      },
    );
  }
}
