import 'dart:convert';
import 'dart:io';
import 'package:bdopsApp/models/authData.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/services/userService.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:jwt_decode_token/jwt_decode_token.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  User _authUser;
  AuthTokens _tokens;
  String _errorMessage;

  Future<bool> loginUser(String email, String password) async {
    var data = await ApIService().loginUser(email: email, password: password);
    if (data.statusCode == 200) {
      _setTokens(authTokensFromJson(data.body));
      _setAuthUser(await UserProvider()
          .fetchSingeUser(decodeJwt(_tokens.access)['user_id']));
    } else {
      AuthError().decodeErrorMessage(data);
    }
    return isUser();
  }

  Future<bool> registerUser(User user) async {
    var resp = await ApIService().registerUser(user);
    if (resp.statusCode == 201) {
      return true;
    } else {
      print(jsonDecode(resp.body));
      // _setMessage(AuthError().decodeErrorMessage(resp));
      return false;
    }
  }

  Future<StreamedResponse> updateProfile({
    @required User user,
    File image,
  }) async {
    var resp = await ApIService().updateProfile(user: user, image: image);
    print(resp.statusCode);
    if (resp.statusCode == 200) {
      _authUser = await UserProvider().fetchSingeUser(_authUser.id);
    } else {
      _setMessage('Could not Update Profile');
    }
    return resp;
  }

  void logoutUser() async {
    _authUser = null;
    _tokens = null;
    _setMessage('You are being logged out.');
    notifyListeners();
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.clear();
  }

  bool isUser() {
    return _authUser != null ? true : false;
  }

  void _setTokens(value) async {
    _tokens = value;
    notifyListeners();
    _storeTokenLocally();
  }

  void _storeTokenLocally() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString('accessToken', _tokens.access);
    sharedPreferences.setString('refreshToken', _tokens.refresh);
  }

  AuthTokens get getTokens {
    return _tokens;
  }

  void _setAuthUser(value) {
    _authUser = value;
    notifyListeners();
  }

  User get getAuthUser {
    return _authUser;
  }

  void _setMessage(value) {
    _errorMessage = value;
    notifyListeners();
  }

  String get getMessage {
    return _errorMessage;
  }
}
