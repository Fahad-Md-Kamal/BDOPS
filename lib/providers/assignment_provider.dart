import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/models/task.dart';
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
    @required Assignment assignment,
    @required int userId,
  }) async {
    try {
      var response = await AssignmentApiService().updateAssignment(
        assignment: assignment,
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

  Future<bool> createTask({@required Task task}) async {
    try {
      var response = await AssignmentApiService().createTask(task: task);
      _addTaskToAssignment(Task.fromJson(response.data));
      return true;
    } catch (e) {
      String msg = 'Could not create task because of error $e';
      _setErrorMessage(msg);
      return false;
    }
  }

  Future<bool> updateTask({
    @required int taskId,
    @required String taskName,
  }) async {
    try {
      var response = await AssignmentApiService().updateTask(
        taskId: taskId,
        taskName: taskName,
      );
      _updateTask(Task.fromJson(response.data));
      return true;
    } catch (e) {
      String msg = 'Could not delete task because of error $e';
      _setErrorMessage(msg);
      return false;
    }
  }

  Future<bool> deleteTask({@required int taskId}) async {
    try {
      await AssignmentApiService().deleteTask(taskId: taskId);
      _deleteTaskFromList(taskId);
      return true;
    } catch (e) {
      String msg = 'Could not delete task because of error $e';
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

  void _addTaskToAssignment(Task task) {
    _assignmentDetail.assignmentTasks.insert(0, task);
    var assignment = _assignmentList.firstWhere(
      (x) => x.id == task.assignment,
    );
    assignment.totalTasks += 1;
    notifyListeners();
  }

  void _updateTask(Task task) {
    var taskIndex = _assignmentDetail.assignmentTasks.indexWhere(
      (x) => x.id == task.id,
    );
    _assignmentDetail.assignmentTasks.replaceRange(
      taskIndex,
      taskIndex + 1,
      [task],
    );
    notifyListeners();
  }

  void _deleteTaskFromList(int taskId) {
    _assignmentDetail.assignmentTasks.removeWhere(
      (x) => x.id == taskId,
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

  toggleTask(Task task) {
    task.toggleIsDone();
    notifyListeners();
  }

  Pagination get getAssignmentPagination => _assignmentPagination;
  List<Assignment> get getAssignmentsList => _assignmentList;
  String get getErrorMessage => _errorMessage;
  Assignment get getDetailAssignment => _assignmentDetail;
}
