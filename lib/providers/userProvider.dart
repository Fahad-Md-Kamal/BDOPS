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
  User _detailUser;
  List<User> _usersList;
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

  Future<List<User>> fetchUsersList() async {
    var resp = await UserService().getAllUsers();
    if (resp.statusCode == 200) {
      return userListFromJson(resp.body);
    } else {
      decodeErrorMessage(resp);
      return _usersList = [];
    }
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

  // Future<User> detailUser(userId) async {
  //   var resp = await fetchSingeUser(userId);

  // }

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

  bool isUser() {
    return _authUser != null ? true : false;
  }

  void _setTokens(value) {
    _tokens = value;
    notifyListeners();
  }

  AuthTokens get getTokens {
    return _tokens;
  }

  void _setLoading(value) {
    _loading = value;
    notifyListeners();
  }

  bool get getLoading {
    return _loading;
  }

  void _setAuthUser(value) {
    _authUser = value;
    notifyListeners();
  }

  User get getAuthUser {
    return _authUser;
  }

  User get getUserDetail {
    return _detailUser;
  }

  void _setMessage(value) {
    _errorMessage = value;
    notifyListeners();
  }

  String get getMessage {
    return _errorMessage;
  }

  void _setUsersList(value) {
    _usersList = value;
    notifyListeners();
  }

  List<User> get getUsersList {
    return _usersList;
  }
}
