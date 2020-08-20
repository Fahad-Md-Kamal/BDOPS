import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/services/ApiService.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ViewState { Busy, Idle }

class UserProvider with ChangeNotifier {
  User _detailUser;
  List<User> _usersList;
  String _errorMessage;
  ViewState _state = ViewState.Idle;

  Future<User> fetchSingeUser(int userId) async {
    _setState(ViewState.Busy);
    try {
      var response = await UserApiService().getUserDetail(userId);
      _setUserDetail(User.fromJson(response.data));
      return getUserDetail;
    } catch (e) {
      // TODO: Dynamic error message
      _setMessage('Could not Fetch User');
      _setState(ViewState.Idle);
      return null;
    }
  }

  Future<bool> updateUserDetail({@required User user}) async {
    try {
      _setState(ViewState.Busy);
      var response = await UserApiService().updateProfile(user: user);
      _setState(ViewState.Idle);

      _setUserDetail(User.fromJson(response.data));

      return true;
    } catch (e) {
      // TODO: Dynamic Error message
      _setMessage('Could not update profile');
      return false;
    }
  }

  Future<bool> fetchUsersList() async {
    _setState(ViewState.Busy);
    try {
      var response = await UserApiService().getAllUsers();
      _setState(ViewState.Idle);
      List<User> _users = [];
      for (var item in response.data) {
        _users.add(User.fromJson(item));
      }
      _setUsersList(_users);
      return true;
    } catch (e) {
      //  TODO: Set error message dynamically;
      _setMessage('Could not Fetch data');
      _setState(ViewState.Idle);
      return false;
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

  void _setState(ViewState viewState) {
    _state = viewState;
    notifyListeners();
  }

  ViewState get getSate => _state;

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
