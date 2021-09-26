import 'package:shared_preferences/shared_preferences.dart';

class RequestHeader {
  Map<String, String>? requestHeader;

  Future initBaseService() async {
    final preferences = await SharedPreferences.getInstance();
    requestHeader = {
      'Accept': 'application/json',
      'Content-Type': 'application/json; charset=utf-8',
      'authorization': 'Bearer ${preferences.getString('accessToken')}',
    };
  }
}
