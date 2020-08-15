import 'dart:convert';

import 'package:http/http.dart';

AuthTokens authTokensFromJson(String str) =>
    AuthTokens.fromJson(json.decode(str));

String authTokensToJson(AuthTokens data) => json.encode(data.toJson());

class AuthTokens {
  AuthTokens({
    this.refresh,
    this.access,
  });

  String refresh;
  String access;

  factory AuthTokens.fromJson(Map<String, dynamic> json) => AuthTokens(
        refresh: json["refresh"] == null ? null : json["refresh"],
        access: json["access"] == null ? null : json["access"],
      );

  Map<String, dynamic> toJson() => {
        "refresh": refresh == null ? null : refresh,
        "access": access == null ? null : access,
      };
}

AuthError authErrorFromJson(String str) => AuthError.fromJson(json.decode(str));

String authErrorToJson(AuthError data) => json.encode(data.toJson());

class AuthError {
  AuthError({
    this.nonFieldErrors,
  });

  List<String> nonFieldErrors;

  factory AuthError.fromJson(Map<String, dynamic> json) => AuthError(
        nonFieldErrors:
            List<String>.from(json["non_field_errors"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "non_field_errors": List<dynamic>.from(nonFieldErrors.map((x) => x)),
      };

  String decodeErrorMessage(Response data) {
    Map<String, dynamic> list = jsonDecode(data.body);
    list.forEach((key, value) {
      return value == String ? value : value[0];
    });
    return 'Could not perform the action';
  }
}
