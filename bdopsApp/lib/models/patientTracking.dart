import 'package:bdopsApp/models/user.dart';

class PatientInfo {
  int? id;
  String? name;
  String? dateOfBirth;
  User? storedBy;
  bool? isStillPositive;
  String? postedOn;
  String? updatedOn;
  String? timestamp;
  String? updated;
  List<WarnedAreas>? warnedAreas;

  PatientInfo(
      {this.id,
      this.name,
      this.dateOfBirth,
      this.storedBy,
      this.isStillPositive,
      this.postedOn,
      this.updatedOn,
      this.timestamp,
      this.updated,
      this.warnedAreas});

  PatientInfo.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    dateOfBirth = json['date_of_birth'];
    storedBy =
        json['stored_by'] != null ? new User.fromJson(json['stored_by']) : null;
    isStillPositive = json['is_still_positive'];
    postedOn = json['posted_on'];
    updatedOn = json['updated_on'];
    timestamp = json['timestamp'];
    updated = json['updated'];
    if (json['warned_areas'] != null) {
      warnedAreas = [];
      json['warned_areas'].forEach((v) {
        warnedAreas!.add(new WarnedAreas.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['date_of_birth'] = this.dateOfBirth;
    if (this.storedBy != null) {
      data['stored_by'] = this.storedBy!.toJson();
    }
    data['is_still_positive'] = this.isStillPositive;
    data['posted_on'] = this.postedOn;
    data['updated_on'] = this.updatedOn;
    data['timestamp'] = this.timestamp;
    data['updated'] = this.updated;
    if (this.warnedAreas != null) {
      data['warned_areas'] = this.warnedAreas!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class WarnedAreas {
  int? id;
  int? patient;
  double? lat;
  double? lng;
  String? postedOn;
  String? updatedOn;
  String? timestamp;
  String? updated;

  WarnedAreas(
      {this.id,
      this.patient,
      this.lat,
      this.lng,
      this.postedOn,
      this.updatedOn,
      this.timestamp,
      this.updated});

  WarnedAreas.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    patient = json['patient'];
    lat = double.parse(json['lat']);
    lng = double.parse(json['lng']);
    postedOn = json['posted_on'];
    updatedOn = json['updated_on'];
    timestamp = json['timestamp'];
    updated = json['updated'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['patient'] = this.patient;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    data['posted_on'] = this.postedOn;
    data['updated_on'] = this.updatedOn;
    data['timestamp'] = this.timestamp;
    data['updated'] = this.updated;
    return data;
  }
}
