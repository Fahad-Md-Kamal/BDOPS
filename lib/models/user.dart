import 'dart:convert';

// List<User> userListFromJson(String str) => List<User>.from(
//       json.decode(str).map((x) => User.fromJson(x)),
//     );

// User userFromJson(String str) => User.fromJson(json.decode(str));

// String userToJson(User data) => json.encode(data.toJson());

// class User {
//   User({
//     this.url,
//     this.id,
//     this.image,
//     this.username,
//     this.nid,
//     this.email,
//     this.password,
//     this.firstName,
//     this.lastName,
//     this.isActive,
//     this.isStaff,
//     this.isAuthority,
//     this.isSpecialist,
//     this.isGeneralUser,
//   });

//   String url;
//   int id;
//   String image;
//   String username;
//   String nid;
//   String email;
//   String password;
//   dynamic firstName;
//   dynamic lastName;
//   bool isActive;
//   bool isStaff;
//   bool isAuthority;
//   bool isSpecialist;
//   bool isGeneralUser;

//   factory User.fromJson(Map<String, dynamic> json) => User(
//         url: json["url"] == null ? null : json["url"],
//         id: json["id"] == null ? null : json["id"],
//         image: json["image"] == null ? null : json["image"],
//         username: json["username"] == null ? null : json["username"],
//         nid: json["nid"] == null ? null : json["nid"],
//         email: json["email"] == null ? null : json["email"],
//         password: json["password"] == null ? null : json["password"],
//         firstName: json["first_name"],
//         lastName: json["last_name"],
//         isActive: json["is_active"],
//         isStaff: json["is_staff"],
//         isAuthority: json["is_authority"],
//         isSpecialist: json["is_specialist"],
//         isGeneralUser: json["is_general_user"],
//       );

//   Map<String, dynamic> toJson() => {
//         "url": url == null ? null : url,
//         "id": id == null ? null : id,
//         "image": image == null ? null : image,
//         "username": username == null ? null : username,
//         "nid": nid == null ? null : nid,
//         "email": email == null ? null : email,
//         "first_name": firstName,
//         "last_name": lastName,
//         "is_active": isActive == false ? false : isActive,
//         "is_staff": isStaff == false ? false : isStaff,
//         "is_authority": isAuthority == false ? false : isAuthority,
//         "is_specialist": isSpecialist == false ? false : isSpecialist,
//         "is_general_user": isGeneralUser == false ? false : isGeneralUser,
//       };

//   void toggleActive() {
//     isActive = !isActive;
//   }

//   void toggleStaff() {
//     isStaff = !isStaff;
//   }

//   void toggleAuthority() {
//     isAuthority = !isAuthority;
//   }

//   void toggleSpecialistUser() {
//     isSpecialist = !isSpecialist;
//   }

//   void toggleGeneralUser() {
//     isGeneralUser = !isGeneralUser;
//   }
// }

class User {
  String url;
  int id;
  String image;
  String username;
  String nid;
  String email;
  String password;
  String firstName;
  String lastName;
  bool isActive;
  bool isStaff;
  bool isAuthority;
  bool isSpecialist;
  bool isGeneralUser;

  User(
      {this.url,
      this.id,
      this.image,
      this.username,
      this.nid,
      this.email,
      this.password,
      this.firstName,
      this.lastName,
      this.isActive,
      this.isStaff,
      this.isAuthority,
      this.isSpecialist,
      this.isGeneralUser});

  User.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    id = json['id'];
    image = json['image'];
    username = json['username'];
    nid = json['nid'];
    email = json['email'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    isActive = json['is_active'];
    isStaff = json['is_staff'];
    isAuthority = json['is_authority'];
    isSpecialist = json['is_specialist'];
    isGeneralUser = json['is_general_user'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['id'] = this.id;
    data['image'] = this.image;
    data['username'] = this.username;
    data['nid'] = this.nid;
    data['email'] = this.email;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['is_active'] = this.isActive;
    data['is_staff'] = this.isStaff;
    data['is_authority'] = this.isAuthority;
    data['is_specialist'] = this.isSpecialist;
    data['is_general_user'] = this.isGeneralUser;
    return data;
  }

  void toggleActive() {
    isActive = !isActive;
  }

  void toggleStaff() {
    isStaff = !isStaff;
  }

  void toggleAuthority() {
    isAuthority = !isAuthority;
  }

  void toggleSpecialistUser() {
    isSpecialist = !isSpecialist;
  }

  void toggleGeneralUser() {
    isGeneralUser = !isGeneralUser;
  }
}
