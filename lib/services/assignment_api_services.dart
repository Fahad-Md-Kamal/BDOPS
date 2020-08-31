import 'package:bdopsApp/shared/const.dart';
import 'package:dio/dio.dart' as http_dio;

class AssignmentApiService {
  http_dio.Dio _dio = http_dio.Dio();

  Future<http_dio.Response> getAllAssignments() async {
    return await _dio.get('$baseUrl/assignment/list');
  }
}
