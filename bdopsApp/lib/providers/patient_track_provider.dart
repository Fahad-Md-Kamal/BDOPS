import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/models/patientTracking.dart';
import 'package:bdopsApp/services/patientTrackingService.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

class PatientTrackerProvider with ChangeNotifier {
  Pagination _pagination = Pagination();
  PatientInfo _patientInfo = PatientInfo();
  List<PatientInfo> _patientInfoList = [];
  List<WarnedAreas> _warnedAreasList = [];
  String? _message;

  Future<bool> fetchPatientList({
    int? limit,
    int? offset,
  }) async {
    try {
      var response = await PatientTrackingApiService().getPatientList(
        limit: limit,
        offset: offset,
      );
      _setPagination(Pagination.fromJson(response.data));

      for (var item in response.data['results']) {
        _setPatientInfoList(PatientInfo.fromJson(item));
      }
      return true;
    } on DioError catch (_) {
      _setMessage('Sorry, Could not complete the action');
      return false;
    }
  }

  Future<bool> createPatientData({
    String? patientName,
    DateTime? patientDoB,
  }) async {
    var response = await PatientTrackingApiService().createPatientData(
      patientName: patientName,
      patientDoB: patientDoB,
    );
    _setPatientDetail(PatientInfo.fromJson(response.data));
    return true;
  }

  Future<bool> fetchPatientDetail(patientId) async {
    try {
      var response = await PatientTrackingApiService()
          .getPatientDetail(patientId: patientId);
      _setPatientDetail(PatientInfo.fromJson(response.data));
      return true;
    } on DioError catch (_) {
      _setMessage('Sorry, Could not complete the action');
      return false;
    }
  }

  Future<bool> createWarnedArea({
    required int? patientId,
    required double lat,
    required double lng,
  }) async {
    var response = await PatientTrackingApiService().storeWarnedAreas(
      patientId: patientId,
      lat: lat,
      lng: lng,
    );

    _addWarnedArea(WarnedAreas.fromJson(response.data));
    return true;
  }

  Future<bool> fetchWarnedAreaList({
    int? limit,
    int? offset,
  }) async {
    try {
      var response = await PatientTrackingApiService().getWarnedAreaList(
        limit: limit,
        offset: offset,
      );
      _setPagination(Pagination.fromJson(response.data));

      for (var item in response.data['results']) {
        _setWarnedAreaList(WarnedAreas.fromJson(item));
      }
      return true;
    } on DioError catch (_) {
      _setMessage('Sorry, Could not complete the action');
      return false;
    }
  }

  Future<bool> deletePatinet({
    required int? patientId,
  }) async {
    try {
      await PatientTrackingApiService().removePatientData(patientId: patientId);
      _setMessage('Patient Information Deleted');

      return true;
    } on DioError catch (_) {
      _setMessage('Sorry, Could not complete the action');
      return false;
    }
  }

  void _setPatientDetail(value) {
    _patientInfo = value;
    notifyListeners();
  }

  void _setPatientInfoList(value) {
    _patientInfoList.add(value);
    notifyListeners();
  }

  void _setWarnedAreaList(value) {
    _warnedAreasList.add(value);
    notifyListeners();
  }

  void _setPagination(value) {
    _pagination = value;
    notifyListeners();
  }

  void emptydata() {
    _patientInfoList = [];
    _warnedAreasList = [];
    notifyListeners();
  }

  void _setMessage(value) {
    _message = value;
    notifyListeners();
  }

  void _addWarnedArea(value) {
    _patientInfo.warnedAreas!.add(value);
    notifyListeners();
  }

  Pagination get getPagination => _pagination;
  List<PatientInfo> get getPatientList => _patientInfoList;
  List<WarnedAreas> get getWarnedAreaList => _warnedAreasList;
  PatientInfo get getPatientDetail => _patientInfo;
  String? get getMessage => _message;
}
