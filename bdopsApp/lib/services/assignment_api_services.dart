import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/models/task.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:dio/dio.dart' as http_dio;
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AssignmentApiService {
  http_dio.Dio _dio = http_dio.Dio();

  Future<http_dio.Response> getAllAssignments({
    int limit,
    int offset,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return await _dio.get(
      '$baseUrl/assignment/list/?limit=$limit&offset=$offset',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer $token',
        },
      ),
    );
  }

  Future<http_dio.Response> createAssignment(Assignment assignment) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return await _dio.post(
      '$baseUrl/assignment/create/',
      data: {
        'Issue_case': assignment.issueCase,
        'assign_to': assignment.assignTo,
      },
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer $token',
        },
      ),
    );
  }

  Future<http_dio.Response> getDetailAssignment({
    @required int assignmentId,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return _dio.get(
      '$baseUrl/assignment/detail/$assignmentId/',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer $token',
        },
      ),
    );
  }

  Future<http_dio.Response> updateAssignment({
    @required Assignment assignment,
    @required int userId,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return await _dio.patch(
      '$baseUrl/assignment/detail/${assignment.id}/',
      data: {
        'assign_to': userId,
        'assignment_tasks': assignment.assignmentTasks,
      },
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer $token',
        },
      ),
    );
  }

  Future<http_dio.Response> deleteAssignment({
    @required assignmentId,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return await _dio.delete(
      '$baseUrl/assignment/detail/$assignmentId/',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer $token',
        },
      ),
    );
  }

  Future<http_dio.Response> createTask({@required Task task}) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return _dio.post(
      '$baseUrl/assignment/task/create/',
      data: {
        'assignment': task.assignment,
        'task_name': task.taskName,
      },
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer $token',
        },
      ),
    );
  }

  Future<http_dio.Response> updateTask({
    @required int taskId,
    @required String taskName,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return _dio.patch(
      '$baseUrl/assignment/task/$taskId/',
      data: {
        'task_name': taskName,
      },
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer $token',
        },
      ),
    );
  }

  Future<http_dio.Response> deleteTask({@required int taskId}) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return _dio.delete(
      '$baseUrl/assignment/task/$taskId/',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer $token',
        },
      ),
    );
  }
}
