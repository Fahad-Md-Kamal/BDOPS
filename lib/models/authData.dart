import 'dart:convert';
import 'package:bdopsApp/models/user.dart';

AuthData authDataFromJson(String str) => AuthData.fromJson(json.decode(str));

String authDataToJson(AuthData data) => json.encode(data.toJson());

class AuthData {
  AuthData({
    this.accessToken,
    this.refreshToken,
    this.user,
  });

  String accessToken;
  String refreshToken;
  User user;

  factory AuthData.fromJson(Map<String, dynamic> json) => AuthData(
        accessToken: json["access_token"] == null ? null : json["access_token"],
        refreshToken:
            json["refresh_token"] == null ? null : json["refresh_token"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
      );

  Map<String, dynamic> toJson() => {
        "access_token": accessToken == null ? null : accessToken,
        "refresh_token": refreshToken == null ? null : refreshToken,
        "user": user == null ? null : user.toJson(),
      };
}
