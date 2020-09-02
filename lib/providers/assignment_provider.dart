import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/services/assignment_api_services.dart';
import 'package:flutter/widgets.dart';

class AssignmentProvider with ChangeNotifier {
  Pagination _assignmentPagination = Pagination();
  List<Assignment> _assignmentList = List<Assignment>();
  Assignment _assignmentDetail = Assignment();
  String _errorMessage = '';

  Future<bool> fetchAllAssignments({
    int limit,
    int offset,
  }) async {
    try {
      var response = await AssignmentApiService().getAllAssignments(
        limit: limit,
        offset: offset,
      );

      _setAssignmentPagination(Pagination.fromJson(response.data));

      for (var assignment in response.data['results']) {
        _setAssignmentList(Assignment.fromJson(assignment));
      }
      return true;
    } catch (e) {
      _setErrorMessage('Could not fetch assignments due to $e type error');
      return false;
    }
  }

  Future<bool> createAssignment(Assignment assignment) async {
    try {
      var response = await AssignmentApiService().createAssignment(assignment);
      _addToAssignmentList(Assignment.fromJson(response.data));
      return true;
    } catch (e) {
      String error = 'Could Not Create Assignment: Error Code: $e';
      _setErrorMessage(error);
      print(error);
      return false;
    }
  }

  Future<bool> fetchSingleAssignment({
    @required int assignmentId,
  }) async {
    try {
      var response = await AssignmentApiService().getDetailAssignment(
        assignmentId: assignmentId,
      );
      _setDetailAssignment(Assignment.fromJson(response.data));
      return true;
    } catch (e) {
      String error = 'Could Not Fetch Assignment Detail: Error Code: $e';
      _setErrorMessage(error);
      print(error);
      return false;
    }
  }

  Future<bool> updateAssignment({
    @required int assignmentId,
    @required int userId,
  }) async {
    try {
      var response = await AssignmentApiService().updateAssignment(
        assignmentId: assignmentId,
        userId: userId,
      );
      _setDetailAssignment(Assignment.fromJson(response.data));
      return true;
    } catch (e) {
      String msg = 'Couldn\t update assignment because of error: $e';
      _setErrorMessage(msg);
      return false;
    }
  }

  Future<bool> deleteAssignment({
    @required assignmentId,
  }) async {
    try {
      await AssignmentApiService().deleteAssignment(
        assignmentId: assignmentId,
      );
      _deleteAssignmentFromList(assignmentId);
      return true;
    } catch (e) {
      String msg = 'Could not Delete Assignment because of Error';
      _setErrorMessage(msg);
      return false;
    }
  }

  void _setAssignmentPagination(Pagination value) {
    _assignmentPagination = value;
    notifyListeners();
  }

  void _addToAssignmentList(Assignment assignment) {
    _assignmentList.insert(0, assignment);
    notifyListeners();
  }

  void _setAssignmentList(value) {
    _assignmentList.add(value);
    notifyListeners();
  }

  void _setDetailAssignment(Assignment assignment) {
    _assignmentDetail = assignment;
    notifyListeners();
  }

  void _deleteAssignmentFromList(int assignmentId) {
    _assignmentList.removeWhere(
      (assignment) => assignment.id == assignmentId,
    );
    notifyListeners();
  }

  void _setErrorMessage(value) {
    _errorMessage = value;
    notifyListeners();
  }

  void emptyData() {
    _assignmentList = [];
    notifyListeners();
  }

  Pagination get getAssignmentPagination => _assignmentPagination;
  List<Assignment> get getAssignmentsList => _assignmentList;
  String get getErrorMessage => _errorMessage;
  Assignment get getDetailAssignment => _assignmentDetail;
}
