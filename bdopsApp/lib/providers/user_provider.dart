import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/services/users_api_service.dart';
import 'package:flutter/foundation.dart';

enum ViewState { Busy, Idle }

class UserProvider with ChangeNotifier {
  Pagination _pagination = Pagination();
  User? _detailUser;
  List<User>? _usersList;
  String? _errorMessage;

  ViewState _state = ViewState.Idle;

  Future<User?> fetchSingeUser(int? userId) async {
    _setState(ViewState.Busy);
    try {
      var response = await UserApiService().getUserDetail(userId);
      _setUserDetail(User.fromJson(response.data));
      return getUserDetail;
    } catch (_) {
      _setMessage('Could not Fetch User');
      _setState(ViewState.Idle);
      return null;
    }
  }

  Future<bool> updateUserDetail({required User user}) async {
    try {
      _setState(ViewState.Busy);
      var response = await UserApiService().updateProfile(user: user);
      _setState(ViewState.Idle);

      _setUserDetail(User.fromJson(response.data));

      return true;
    } catch (_) {
      // TODO: Dynamic Error message
      _setMessage('Could not update profile');
      return false;
    }
  }

  Future<bool> fetchUsersList({
    int? limit,
    int? offset,
    bool? isAuthority,
    bool? isGeneralUser,
    bool? isSpecialist,
    bool? isStaff,
  }) async {
    _setState(ViewState.Busy);
    try {
      var response = await UserApiService().getAllUsers(
        limit: limit,
        offset: offset,
        isAuthority: isAuthority,
        isGeneralUser: isGeneralUser,
        isSpecialist: isSpecialist,
        isStaff: isStaff,
      );
      _setState(ViewState.Idle);

      _setPagination(Pagination.fromJson(response.data));
      for (var _user in response.data['results']) {
        _setUsersList(User.fromJson(_user));
      }

      return true;
    } catch (_) {
      //  TODO: Set error message dynamically;
      _setMessage('Could not Fetch data');
      _setState(ViewState.Idle);
      return false;
    }
  }

  void emptydata() {
    _usersList = [];
    _detailUser = null;
    notifyListeners();
  }

  void _setPagination(data) {
    _pagination = data;
    notifyListeners();
  }

  void _setUserDetail(data) {
    _detailUser = data;
    notifyListeners();
  }

  void _setMessage(value) {
    _errorMessage = value;
    notifyListeners();
  }

  void _setUsersList(value) {
    _usersList!.add(value);
    notifyListeners();
  }

  void _setState(ViewState viewState) {
    _state = viewState;
    notifyListeners();
  }

  void toggleActive(User user) {
    user.isActive = !user.isActive!;
    notifyListeners();
  }

  void toggleStaff(User user) {
    user.isStaff = !user.isStaff!;
    notifyListeners();
  }

  void toggleAuthority(User user) {
    user.isAuthority = !user.isAuthority!;
    notifyListeners();
  }

  void toggleSpecialistUser(User user) {
    user.isSpecialist = !user.isSpecialist!;
    notifyListeners();
  }

  void toggleGeneralUser(User user) {
    user.isGeneralUser = !user.isGeneralUser!;
    notifyListeners();
  }

  User? get getUserDetail => _detailUser;
  String? get getMessage => _errorMessage;
  List<User>? get getUsersList => _usersList;
  Pagination get getUserPagination => _pagination;
  ViewState get getSate => _state;
}
