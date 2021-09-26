import 'dart:convert';

import 'package:http/http.dart';

class AuthTokens {
  String? refresh;
  String? access;

  AuthTokens({this.refresh, this.access});

  AuthTokens.fromJson(Map<String, dynamic> json) {
    refresh = json['refresh'];
    access = json['access'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['refresh'] = this.refresh;
    data['access'] = this.access;
    return data;
  }
}

AuthError authErrorFromJson(String str) => AuthError.fromJson(json.decode(str));

String authErrorToJson(AuthError data) => json.encode(data.toJson());

class AuthError {
  AuthError({
    this.nonFieldErrors,
  });

  List<String>? nonFieldErrors;

  factory AuthError.fromJson(Map<String, dynamic> json) => AuthError(
        nonFieldErrors:
            List<String>.from(json["non_field_errors"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "non_field_errors": List<dynamic>.from(nonFieldErrors!.map((x) => x)),
      };

  String decodeErrorMessage(Response data) {
    Map<String, dynamic> list = jsonDecode(data.body);
    list.forEach((key, value) {
      return value == String ? value : value[0];
    });
    return 'Could not perform the action';
  }
}
