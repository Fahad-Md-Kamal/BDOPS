import 'dart:io';

import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/models/comments.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:dio/dio.dart' as http_dio;
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ForumApiService {
  http_dio.Dio _dio = http_dio.Dio();

  Future<http_dio.Response> getAllPosts({
    int? limit,
    int? offset,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return await _dio.get(
      '$baseUrl/forum/blog/list/?limit=$limit&offset=$offset',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': token == null ? null : 'Bearer $token',
        },
      ),
    );
  }

  Future<http_dio.Response> getAPost(postId) async {
    final preferences = await SharedPreferences.getInstance();
    var token = preferences.getString('accessToken');
    return await _dio.get(
      '$baseUrl/forum/blog/$postId/',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': token == null ? null : 'Bearer $token',
        },
      ),
    );
  }

  Future<http_dio.Response> createBlogPost(
      {required BlogPost blogPost, File? image}) async {
    final preferences = await SharedPreferences.getInstance();
    http_dio.FormData formData = http_dio.FormData.fromMap(
      {
        'title': blogPost.title,
        'content': blogPost.content,
        'content_image': image == null
            ? null
            : await http_dio.MultipartFile.fromFile(image.path),
      },
    );
    return await _dio.post(
      '$baseUrl/forum/blog/write/',
      data: formData,
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  Future<http_dio.Response> updateBlogPost({
    required BlogPost blogPost,
    File? image,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    http_dio.FormData formData = http_dio.FormData.fromMap(
      {
        'title': blogPost.title,
        'content': blogPost.content,
        'is_approved': blogPost.isApproved,
        'content_image': image == null
            ? null
            : await http_dio.MultipartFile.fromFile(image.path),
      },
    );
    return await _dio.patch(
      '$baseUrl/forum/blog/${blogPost.id}/',
      data: formData,
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  Future<http_dio.Response> deleteBlogPost(postId) async {
    final preferences = await SharedPreferences.getInstance();

    return await _dio.delete(
      '$baseUrl/forum/blog/$postId/',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  Future<http_dio.Response> createComment({
    required BlogPost blogPost,
    CommentModel? parentComment,
    required commentText,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    http_dio.FormData formData = http_dio.FormData.fromMap(
      {
        "blog": "${blogPost.id}",
        "parent_comment": parentComment == null ? null : "${parentComment.id}",
        "content": "$commentText",
      },
    );

    return await _dio.post(
      '$baseUrl/forum/blog/comment/write/',
      data: formData,
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }

  Future<http_dio.Response> deleteComment(commentId) async {
    final preferences = await SharedPreferences.getInstance();
    return await _dio.delete(
      '$baseUrl/forum/blog/comment/detail/$commentId/',
      options: http_dio.Options(
        responseType: http_dio.ResponseType.json,
        headers: {
          'authorization': 'Bearer ${preferences.getString('accessToken')}',
        },
      ),
    );
  }
}
