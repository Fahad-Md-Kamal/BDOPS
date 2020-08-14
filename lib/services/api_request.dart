import 'package:app/utils/text_decorations.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiRequest {
  Future<http.Response> loginUser({@required email, @required password}) async {
    return await http.post('$baseUrl/user/login/', body: {
      'email': '$email',
      'password': '$password',
    });
  }

  Future<http.Response> getAUser({@required userId}) async {
    return await http.get('$baseUrl/user/$userId/');
  }
}
