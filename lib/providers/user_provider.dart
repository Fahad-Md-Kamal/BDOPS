import 'package:bdopsApp/models/authData.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/services/userService.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

enum ViewState { Busy, Idle }

class UserProvider with ChangeNotifier {
  User _detailUser;
  List<User> _usersList;
  String _errorMessage;
  ViewState _state = ViewState.Idle;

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

  Future<bool> fetchUsersList() async {
    var resp = await ApIService().getAllUsers();
    if (resp.statusCode == 200) {
      userListFromJson(resp.body);
      _setUsersList(userListFromJson(resp.body));
      return true;
    } else {
      _setMessage(AuthError().decodeErrorMessage(resp));
      return false;
    }
  }

  Future<Response> registerUser(User user) async {
    var resp = await ApIService().registerUser(user);
    if (resp.statusCode == 201) {
      return resp;
    } else {
      AuthError().decodeErrorMessage(resp);
      return resp;
    }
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
}
