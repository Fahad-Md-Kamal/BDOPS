import 'package:bdopsApp/models/authData.dart';
import 'package:bdopsApp/services/authService.dart';
import 'package:flutter/material.dart';

class UserProvider with ChangeNotifier {
  AuthData authUser;
  String errorMessage;
  bool loading = false;
  bool isLoggedin = false;

  Future<bool> fetchUser(email, password) async {
    setLoading(true);

    await AuthService()
        .loginUser(
          email: email,
          password: password,
        )
        .then(
          (value) => {
            if (value.statusCode == 200)
              {
                setLoading(false),
                setAuthUser(authDataFromJson(value.body)),
              }
            else
              {
                setMessage('Faild to Log in user'),
                print(value.statusCode),
              }
          },
        );

    return isUser();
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

  bool getLoading() {
    return loading;
  }

  AuthData getAuthUser(value) {
    return authUser;
  }

  String getMessage(value) {
    return errorMessage;
  }

  bool isUser() {
    return isLoggedin = authUser != null ? true : false;
  }
}
