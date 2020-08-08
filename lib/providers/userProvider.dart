import 'dart:convert';

import 'package:bdopsApp/models/authData.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/services/userService.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:jwt_decode_token/jwt_decode_token.dart';

class UserProvider with ChangeNotifier {
  User _authUser;
  AuthTokens _tokens;
  String _errorMessage;
  bool _loading = false;

  Future<bool> fetchUser(String email, String password) async {
    setLoading(true);

    var data = await AuthService().loginUser(email: email, password: password);
    if (data.statusCode == 200) {
      setTokens(authTokensFromJson(data.body));
      // Getting Authenticated user's data by decoding the JWT token
      User user = await fetchSingeUser(decodeJwt(_tokens.access)['user_id']);
      // Populating authenticated user's data with provided data;
      setAuthUser(user);
      setLoading(false);
    } else {
      decodeErrorMessage(data);
      setLoading(false);
    }
    return isUser();
  }

  Future<User> fetchSingeUser(int userId) async {
    var resp = await AuthService().getAUser(userId);
    if (resp.statusCode == 200) {
      return userFromJson(resp.body);
    } else {
      return null;
    }
  }

  Future<User> fetchUsersList() async {
    var resp = await AuthService().getAllUsers();
    // TODO: Modify it to serialize all users
    return userFromJson(resp.body);
  }

  Future<Response> registerUser(User user) async {
    var resp = await AuthService().registerUser(user);
    if (resp.statusCode == 201) {
      return resp;
    } else {
      decodeErrorMessage(resp);
      return resp;
    }
  }

  // decoding API messages
  void decodeErrorMessage(Response data) {
    Map<String, dynamic> list = jsonDecode(data.body);
    list.forEach((key, value) {
      value is String ? setMessage(value) : setMessage(value[0]);
    });
  }

  void setTokens(value) {
    _tokens = value;
    notifyListeners();
  }

  void setLoading(value) {
    _loading = value;
    notifyListeners();
  }

  void setAuthUser(value) {
    _authUser = value;
    notifyListeners();
  }

  void setMessage(value) {
    _errorMessage = value;
    notifyListeners();
  }

  AuthTokens getTokens(value) {
    return _tokens;
  }

  bool getLoading() {
    return _loading;
  }

  User getAuthUser() {
    return _authUser;
  }

  String getMessage() {
    return _errorMessage;
  }

  bool isUser() {
    return _authUser != null ? true : false;
  }
}
