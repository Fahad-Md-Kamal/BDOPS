import 'dart:io';
import 'package:bdopsApp/models/authData.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/services/users_api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:jwt_decode_token/jwt_decode_token.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ViewState { Busy, Idle }

class AuthProvider with ChangeNotifier {
  User _authUser;
  AuthTokens _tokens;
  String _errorMessage;
  ViewState _state = ViewState.Idle;

  Future<bool> registerUser(User user) async {
    try {
      setState(ViewState.Busy);
      var response = await UserApiService().registerUser(user);
      setState(ViewState.Idle);

      if (response.statusCode == 201) {
        _setMessage('Go to your email to confirm the account');
      }
      return true;
    } catch (e) {
      // TODO: Dynamic Error message
      _setMessage('Could not register this moment');
      return false;
    }
  }

  Future<bool> loginUser(String email, String password) async {
    try {
      setState(ViewState.Busy);

      var response = await UserApiService().loginUser(
        email: email,
        password: password,
      );
      setState(ViewState.Idle);
      _setTokens(AuthTokens.fromJson(response.data));
      _setAuthUser();
      return true;
    } catch (e) {
      // TODO: set dynamic error message
      _setMessage('Faild to login with the provided credentials');
      return false;
    }
  }

  Future<bool> updateProfile({
    @required User user,
    File image,
  }) async {
    try {
      await UserApiService().updateProfile(
        user: user,
        image: image,
      );
      _setAuthUser();
      return true;
    } catch (e) {
      // TODO: Dynamic Error message
      _setMessage('Could not update profile');
      return false;
    }
  }

  void _setAuthUser() async {
    int userId = decodeJwt(_tokens.access)['user_id'];
    _authUser = await UserProvider().fetchSingeUser(userId);
    notifyListeners();
  }

  void logoutUser() async {
    _authUser = null;
    _tokens = null;
    _setMessage('You are being logged out.');
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.clear();
    notifyListeners();
  }

  bool isUser() {
    return _authUser != null ? true : false;
  }

  void _setTokens(value) async {
    _tokens = value;
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.setString('accessToken', _tokens.access);
    sharedPreferences.setString('refreshToken', _tokens.refresh);
    notifyListeners();
  }

  AuthTokens get getTokens {
    return _tokens;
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

  void setState(ViewState viewState) {
    _state = viewState;
    notifyListeners();
  }

  ViewState get state => _state;
}
