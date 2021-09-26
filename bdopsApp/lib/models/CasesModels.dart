import 'package:bdopsApp/models/user.dart';

class CaseDetail {
  int? id;
  User? user;
  int? detectedImage;
  DetectedImage? checkedImage;
  String? postedOn;
  String? updatedOn;
  User? updatedBy;
  double? lat;
  double? lng;
  bool? isSolved;
  bool? isApproved;

  CaseDetail(
      {this.id,
      this.user,
      this.detectedImage,
      this.checkedImage,
      this.postedOn,
      this.updatedOn,
      this.updatedBy,
      this.lat,
      this.lng,
      this.isSolved,
      this.isApproved});

  CaseDetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    detectedImage = json['detected_image'];
    checkedImage = json['checked_image'] != null
        ? new DetectedImage.fromJson(json['checked_image'])
        : null;
    postedOn = json['posted_on'];
    updatedOn = json['updated_on'];
    updatedBy = json['updated_by'];
    lat = double.parse(json['lat']);
    lng = double.parse(json['lng']);
    isSolved = json['is_solved'];
    isApproved = json['is_approved'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['detected_image'] = this.detectedImage;
    if (this.checkedImage != null) {
      data['checked_image'] = this.checkedImage!.toJson();
    }
    data['posted_on'] = this.postedOn;
    data['updated_on'] = this.updatedOn;
    data['updated_by'] = this.updatedBy;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    data['is_solved'] = this.isSolved;
    data['is_approved'] = this.isApproved;
    return data;
  }
}

class DetectedImage {
  int? id;
  String? image;
  String? postedOn;
  String? updatedOn;
  User? user;

  DetectedImage({this.id, this.image, this.user});

  DetectedImage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    image = json['image'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['image'] = this.image;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}
