import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/models/patientTracking.dart';
import 'package:bdopsApp/services/patientTrackingService.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

class PatientTrackerProvider with ChangeNotifier {
  Pagination _pagination = Pagination();
  PatientInfo _patientInfo = PatientInfo();
  List<PatientInfo> _patientInfoList = [];

  Future<bool> fetchPatientList({
    int limit,
    int offset,
  }) async {
    // try {
    var response = await PatientTrackingApiService().getPatientList(
      limit: limit,
      offset: offset,
    );
    _setPagination(Pagination.fromJson(response.data));

    for (var item in response.data['results']) {
      _setPatientInfoList(PatientInfo.fromJson(item));
    }
    return true;
    // } on DioError catch (e) {
    //   return false;
    // }
  }

  Future<bool> fetchPatientDetail(patientId) async {
    var response = await PatientTrackingApiService()
        .getPatientDetail(patientId: patientId);
    _setPatientDetail(PatientInfo.fromJson(response.data));
    return true;
  }

  void _setPatientDetail(value) {
    _patientInfo = value;
    notifyListeners();
  }

  void _setPatientInfoList(value) {
    _patientInfoList.add(value);
    notifyListeners();
  }

  void _setPagination(value) {
    _pagination = value;
    notifyListeners();
  }

  void emptydata() {
    _patientInfoList = [];
    notifyListeners();
  }

  Pagination get getPagination => _pagination;
  List<PatientInfo> get getPatientList => _patientInfoList;
  PatientInfo get getPatientDetail => _patientInfo;
}
