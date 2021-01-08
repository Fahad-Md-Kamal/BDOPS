import 'dart:io';

import 'package:bdopsApp/models/CasesModels.dart';
import 'package:bdopsApp/models/chartData.dart';
import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/services/casesApiService.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

enum CaseState { Approve, Solved }

class CasesProvider with ChangeNotifier {
  Pagination _pagination = Pagination();
  String _message;
  DetectedImage _checkedImage;
  List<CaseDetail> _casesList = [];
  List<CaseDetail> _clasterCasesList = [];
  CaseDetail _caseDetail;
  List<ChartData> _chartDataList = [];

  var timeSeries;

  // POST: Image to check
  Future checkImage({@required File image}) async {
    var response = await CasesApiService().checkImage(image: image);
    _setCheckdImage(DetectedImage.fromJson(response.data));
  }

  // POST: Case to Store

  Future<bool> createNewCase({@required CaseDetail caseDetail}) async {
    try {
      var response = await CasesApiService().postNewCase(
        caseDetail: caseDetail,
      );
      _addToList(CaseDetail.fromJson(response.data));
      return true;
    } on DioError catch (e) {
      _setMessage(
          "Sorry, Could not complete the action due to ${e.response.statusCode}");
      return false;
    }
  }

  // GET: get all Cases
  Future<bool> fetchCasesForCluster({
    int limit,
    int offset,
    bool isSolved,
    bool isApproved,
  }) async {
    try {
      var response = await CasesApiService().getAllCases(
        limit: limit,
        offset: offset,
        isSolved: isSolved,
        isApproved: isApproved,
      );
      _setPagination(Pagination.fromJson(response.data));
      for (var obj in response.data['results']) {
        _setClasterCasesList(CaseDetail.fromJson(obj));
      }
      return true;
    } on DioError catch (e) {
      _setMessage(
          "Sorry, Could not complete the action due to ${e.response.statusCode}");
      return false;
    }
  }

  // GET: get all Cases
  Future<bool> fetchAllCases({
    int limit,
    int offset,
    bool isSolved,
    bool isApproved,
  }) async {
    try {
      var response = await CasesApiService().getAllCases(
        limit: limit,
        offset: offset,
        isSolved: isSolved,
        isApproved: isApproved,
      );
      _setPagination(Pagination.fromJson(response.data));
      for (var obj in response.data['results']) {
        _setCasesList(CaseDetail.fromJson(obj));
      }
      return true;
    } on DioError catch (e) {
      _setMessage(
          "Sorry, Could not complete the action due to ${e.response.statusCode}");
      return false;
    }
  }

  // GET: get single single case
  void fetchCaseDetail(int caseId) {
    _setDetailCase(_casesList.firstWhere((x) => x.id == caseId));
  }

  Future<bool> caseUpdate({@required caseState}) async {
    try {
      var response = await CasesApiService().updateCase(
        caseObject: _caseDetail,
        changeState: caseState,
      );

      _updateCase(CaseDetail.fromJson(response.data));

      return true;
    } on DioError catch (e) {
      _setMessage(
          "Sorry, Could not complete the action due to ${e.response.statusCode}");
      return false;
    }
  }

  Future<bool> fetchChartData() async {
    try {
      if (_chartDataList.isNotEmpty) {
        return false;
      }

      var response = await CasesApiService().getChartData();
      Map data = response.data;
      data.forEach((key, value) {
        _chartDataList.add(new ChartData(key, value));
      });
      return true;
    } on DioError catch (e) {
      _setMessage(e.error);
      return false;
    }
  }

  void _setDetailCase(value) {
    _caseDetail = value;
    notifyListeners();
  }

  void _setCasesList(value) {
    _casesList.add(value);
    notifyListeners();
  }

  void _setClasterCasesList(value) {
    _clasterCasesList.add(value);
    notifyListeners();
  }

  void _addToList(value) {
    _casesList.insert(0, value);
    notifyListeners();
  }

  void _updateCase(CaseDetail caseDetail) {
    int idx = _casesList.indexWhere(
      (element) => element.id == caseDetail.id,
    );
    _casesList.replaceRange(
      idx,
      idx + 1,
      [caseDetail],
    );
    _setDetailCase(caseDetail);
    notifyListeners();
  }

  void _setCheckdImage(data) {
    _checkedImage = data;
    notifyListeners();
  }

  void emptydata() {
    _casesList.clear();
    notifyListeners();
  }

  void _setPagination(value) {
    _pagination = value;
    notifyListeners();
  }

  void _setMessage(value) {
    _message = value;
    notifyListeners();
  }

  void removeCheckedImage() {
    _checkedImage = null;
    notifyListeners();
  }

  DetectedImage get getCheckedImageResult => _checkedImage;
  String get getMessage => _message;
  List<CaseDetail> get getCasesList => _casesList;
  List<CaseDetail> get getClasterCasesList => _clasterCasesList;
  Pagination get getCasesPaginator => _pagination;
  CaseDetail get getDetailCase => _caseDetail;
  List<ChartData> get getChartData => _chartDataList;
}
