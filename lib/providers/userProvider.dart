import 'dart:convert';
import 'dart:io';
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

  Future<bool> loginUser(String email, String password) async {
    _setLoading(true);

    var data = await UserService().loginUser(email: email, password: password);
    if (data.statusCode == 200) {
      _setTokens(authTokensFromJson(data.body));
      User user = await fetchSingeUser(decodeJwt(_tokens.access)['user_id']);
      _setAuthUser(user);
      _setLoading(false);
    } else {
      decodeErrorMessage(data);
      _setLoading(false);
    }
    return isUser();
  }

  Future<User> fetchSingeUser(int userId) async {
    var resp = await UserService().getAUser(userId);
    if (resp.statusCode == 200) {
      return userFromJson(resp.body);
    } else {
      decodeErrorMessage(resp);
      return null;
    }
  }

  Future<User> fetchUsersList() async {
    var resp = await UserService().getAllUsers();
    // TODO: Modify it to serialize all users
    return userFromJson(resp.body);
  }

  Future<Response> registerUser(User user) async {
    var resp = await UserService().registerUser(user);
    if (resp.statusCode == 201) {
      return resp;
    } else {
      decodeErrorMessage(resp);
      return resp;
    }
  }

  Future<StreamedResponse> updateProfile({
    @required User user,
    File image,
  }) async {
    var resp = await UserService().updateProfile(user, image);

    if (resp.statusCode == 200) {
      _authUser = await fetchSingeUser(_authUser.id);
    } else {
      _setMessage('Could not Update Profile');
    }
    return resp;
  }

  void logoutUser() {
    _setAuthUser(null);
    _setTokens(null);
    _setLoading(false);
    _setMessage('You are being logged out.');
  }

  // decoding API messages
  void decodeErrorMessage(Response data) {
    Map<String, dynamic> list = jsonDecode(data.body);
    list.forEach((key, value) {
      value is String ? _setMessage(value) : _setMessage(value[0]);
    });
  }

  void _setTokens(value) {
    _tokens = value;
    notifyListeners();
  }

  void _setLoading(value) {
    _loading = value;
    notifyListeners();
  }

  void _setAuthUser(value) {
    _authUser = value;
    notifyListeners();
  }

  void _setMessage(value) {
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
