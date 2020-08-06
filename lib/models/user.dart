// To parse this JSON data, do
//
//     final User = UserFromJson(jsonString);

import 'dart:convert';

class User {
  User({
    this.url,
    this.id,
    this.profilePic,
    this.username,
    this.nid,
    this.email,
    this.firstName,
    this.lastName,
    this.isActive,
    this.isStaff,
    this.isAuthority,
    this.isGeneralUser,
  });

  String url;
  int id;
  String profilePic;
  dynamic username;
  String nid;
  String email;
  dynamic firstName;
  dynamic lastName;
  bool isActive;
  bool isStaff;
  bool isAuthority;
  bool isGeneralUser;

  factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory User.fromJson(Map<String, dynamic> json) => User(
        url: json["url"] == null ? null : json["url"],
        id: json["id"] == null ? null : json["id"],
        profilePic: json["profile_pic"] == null ? null : json["profile_pic"],
        username: json["username"],
        nid: json["nid"],
        email: json["email"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        isActive: json["is_active"] == null ? null : json["is_active"],
        isStaff: json["is_staff"] == null ? null : json["is_staff"],
        isAuthority: json["is_authority"] == null ? null : json["is_authority"],
        isGeneralUser:
            json["is_general_user"] == null ? null : json["is_general_user"],
      );

  Map<String, dynamic> toJson() => {
        "url": url == null ? null : url,
        "id": id == null ? null : id,
        "profile_pic": profilePic == null ? null : profilePic,
        "username": username,
        "nid": nid == null ? null : nid,
        "email": email == null ? null : email,
        "first_name": firstName,
        "last_name": lastName,
        "is_active": isActive == null ? null : isActive,
        "is_staff": isStaff == null ? null : isStaff,
        "is_authority": isAuthority == null ? null : isAuthority,
        "is_general_user": isGeneralUser == null ? null : isGeneralUser,
      };
}
