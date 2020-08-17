import 'dart:convert';

import 'package:bdopsApp/models/authData.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/services/userService.dart';
import 'package:flutter/foundation.dart';

enum ViewState { Busy, Idle }

class UserProvider with ChangeNotifier {
  User _detailUser;
  List<User> _usersList;
  String _errorMessage;
  ViewState _state = ViewState.Idle;
  int _statusCode;

  Future<User> fetchSingeUser(int userId) async {
    setState(ViewState.Busy);

    var resp = await ApIService().getAUser(userId);

    setState(ViewState.Idle);

    if (resp.statusCode == 200) {
      var user = (userFromJson(resp.body));
      _setUserDetail(user);
      return user;
    } else {
      AuthError().decodeErrorMessage(resp);
      return null;
    }
  }

  Future<bool> updateUserDetail(User user) async {
    var resp = await ApIService().updateUserDetail(user: user);
    if (resp.statusCode == 200) {
      _setUserDetail(userFromJson(resp.body));
      return true;
    }
    _setMessage(authErrorFromJson(resp.body));
    return false;
  }

  Future<bool> fetchUsersList() async {
    var resp = await ApIService().getAllUsers();
    if (resp.statusCode == 200) {
      userListFromJson(resp.body);
      _setUsersList(userListFromJson(resp.body));
      return true;
    } else {
      _setMessage(jsonDecode(resp.body)['detail']);
      _setStatusCode(resp.statusCode);
      return false;
    }
  }

  void _setStatusCode(value) {
    _statusCode = value;
  }

  int get getStatusCode {
    return _statusCode;
  }

  void _setUserDetail(data) {
    _detailUser = data;
    notifyListeners();
  }

  User get getUserDetail => _detailUser;

  void _setMessage(value) {
    _errorMessage = value;
    notifyListeners();
  }

  String get getMessage => _errorMessage;

  void _setUsersList(value) {
    _usersList = value;
    notifyListeners();
  }

  List<User> get getUsersList => _usersList;

  void setState(ViewState viewState) {
    _state = viewState;
    notifyListeners();
  }

  ViewState get state => _state;

  void toggleActive(User user) {
    user.isActive = !user.isActive;
    notifyListeners();
  }

  void toggleStaff(User user) {
    user.isStaff = !user.isStaff;
    notifyListeners();
  }

  void toggleAuthority(User user) {
    user.isAuthority = !user.isAuthority;
    notifyListeners();
  }

  void toggleSpecialistUser(User user) {
    user.isSpecialist = !user.isSpecialist;
    notifyListeners();
  }

  void toggleGeneralUser(User user) {
    user.isGeneralUser = !user.isGeneralUser;
    notifyListeners();
  }
}
