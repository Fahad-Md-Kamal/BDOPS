import 'dart:convert';

import 'package:bdopsApp/models/authData.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/services/userService.dart';
import 'package:flutter/foundation.dart';
import 'package:jwt_decode_token/jwt_decode_token.dart';

class UserProvider with ChangeNotifier {
  User authUser;
  AuthTokens tokens;
  String errorMessage;
  bool loading = false;

  Future<bool> fetchUser(email, password) async {
    setLoading(true);

    var data = await AuthService().loginUser(email: email, password: password);
    if (data.statusCode == 200) {
      setTokens(authTokensFromJson(data.body));
      // Getting Authenticated user's data by decoding the JWT token
      User user = await fetchSingeUser(decodeJwt(tokens.access)['user_id']);
      // Populating authenticated user's data with provided data;
      setAuthUser(user);
      setLoading(false);
    } else {
      setMessage(authErrorFromJson(data.body).nonFieldErrors[0]);
      setLoading(false);
    }
    return isUser();
  }

  Future<User> fetchSingeUser(userId) async {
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

  void setTokens(value) {
    tokens = value;
    notifyListeners();
  }

  void setLoading(value) {
    loading = value;
    notifyListeners();
  }

  void setAuthUser(value) {
    authUser = value;
    notifyListeners();
  }

  void setMessage(value) {
    errorMessage = value;
    notifyListeners();
  }

  AuthTokens getTokens(value) {
    return tokens;
  }

  bool getLoading() {
    return loading;
  }

  User getAuthUser(value) {
    return authUser;
  }

  String getMessage(value) {
    return errorMessage;
  }

  bool isUser() {
    return authUser != null ? true : false;
  }
}
