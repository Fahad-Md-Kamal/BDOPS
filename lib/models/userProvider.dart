import 'package:bdopsApp/models/authData.dart';
import 'package:bdopsApp/services/authService.dart';
import 'package:flutter/foundation.dart';

class UserProvider with ChangeNotifier {
  AuthData authUser;
  String errorMessage;
  bool loading = false;

  Future<bool> fetchUser(email, password) async {
    setLoading(true);

    await AuthService().loginUser(email: email, password: password).then(
          (data) => {
            if (data.statusCode == 200)
              {
                setLoading(false),
                print(loading),
                setAuthUser(authDataFromJson(data.body)),
              }
            else
              {
                setMessage(authErrorFromJson(data.body).nonFieldErrors[0]),
                setLoading(false),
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
    return authUser != null ? true : false;
  }
}
