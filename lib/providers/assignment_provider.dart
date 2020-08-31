import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/services/assignment_api_services.dart';
import 'package:flutter/widgets.dart';

class AssignmentProvider with ChangeNotifier {
  Pagination _assignmentPagination = Pagination();
  List<Assignment> _assignmentList = List<Assignment>();
  String _errorMessage = '';

  Future<bool> fetchAllAssignments() async {
    try {
      var response = await AssignmentApiService().getAllAssignments();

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

  void _setAssignmentPagination(value) {
    _assignmentPagination = value;
    notifyListeners();
  }

  void _setAssignmentList(value) {
    _assignmentList.add(value);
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

  Pagination get assignmentPagination => _assignmentPagination;
  List<Assignment> get getAssignmentsList => _assignmentList;
  String get getErrorMessage => _errorMessage;
}
