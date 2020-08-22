import 'package:bdopsApp/shared/const.dart';
import 'package:dio/dio.dart' as http_dio;

class ForumApiService {
  http_dio.Dio _dio = http_dio.Dio();

  Future<http_dio.Response> getAllPosts() async {
    return await _dio.get('$baseUrl/forum/blog/list/');
  }

  Future<http_dio.Response> getAPost(postId) async {
    return await _dio.get('$baseUrl/forum/blog/$postId/');
  }
}
