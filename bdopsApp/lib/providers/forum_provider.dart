import 'dart:io';

import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/models/comments.dart';
import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/services/forum_api_service.dart';
import 'package:flutter/widgets.dart';

class ForumProvider with ChangeNotifier {
  Pagination _pagination = Pagination();
  String? _errorMessage;
  BlogPost? _blogPostDetail = BlogPost();
  List<BlogPost> _blogPostList = [];

  Future<bool> fetchAllBlogs({
    int? limit,
    int? offset,
  }) async {
    try {
      var response = await ForumApiService().getAllPosts(
        limit: limit,
        offset: offset,
      );
      _setPagination(Pagination.fromJson(response.data));

      for (var user in response.data['results']) {
        _setBlogList(BlogPost.fromJson(user));
      }

      _setMessage('Data loaded successfully');
      return true;
    } catch (_) {
      _setMessage('Could not fetch data');
      return false;
    }
  }

  Future<bool> fetchSingleBlog(blogId) async {
    List<CommentModel> comments = [];
    try {
      var response = await ForumApiService().getAPost(blogId);

      BlogPost _blog = (BlogPost.fromJson(response.data));
      for (var comment in _blog.comments!) {
        comments.add(comment);
      }
      _setBlogDetail(_blog);

      _setMessage('Blog Detail Fetched');
      return true;
    } catch (_) {
      _setMessage('Could not fetch data');
      return false;
    }
  }

  Future<bool> createABlogPost(BlogPost blogPost, File? image) async {
    try {
      var response = await ForumApiService().createBlogPost(
        blogPost: blogPost,
        image: image,
      );
      var blog = BlogPost.fromJson(response.data);
      _setBlogDetail(blog);
      _addPostToList(blog);
      return true;
    } catch (_) {
      _setMessage('Could not Create Blog post');
      return false;
    }
  }

  Future<bool> updateBlogPost({required BlogPost blogPost, File? image}) async {
    try {
      var response = await ForumApiService().updateBlogPost(
        blogPost: blogPost,
        image: image,
      );
      var post = BlogPost.fromJson(response.data);
      _setBlogDetail(post);
      return true;
    } catch (_) {
      _setMessage('Could not Update Blog post');
      return false;
    }
  }

  Future<bool> deleteBlogPost(blogId) async {
    try {
      await ForumApiService().deleteBlogPost(blogId);
      _deletePostFromList(blogId);
      _setMessage('Post Deleted.');
      return true;
    } catch (_) {
      _setMessage('Could not Update Blog post');
      return false;
    }
  }

  Future<bool> createComment({
    required BlogPost blogPost,
    CommentModel? parentComment,
    required commentText,
  }) async {
    try {
      var response = await ForumApiService().createComment(
        blogPost: blogPost,
        commentText: commentText,
        parentComment: parentComment,
      );

      if (parentComment == null) {
        _addcommentToList(CommentModel.fromJson(response.data));
      } else {
        _addReplyToList(
          commentId: parentComment.id,
          reply: Reply.fromJson(response.data),
        );
      }

      return true;
    } catch (_) {
      _setMessage('Could not add the comment');
      return false;
    }
  }

  Future<bool> deleteComment(commentId) async {
    try {
      await ForumApiService().deleteComment(commentId);
      _removeCommentFromCommentList(commentId);
      return true;
    } catch (_) {
      _setMessage('Could not add the comment');
      return false;
    }
  }

  Future<bool> deleteReply({required commentId, required replyId}) async {
    try {
      await ForumApiService().deleteComment(replyId);
      _removeReplyFromCommentList(commentId: commentId, replyId: replyId);
      return true;
    } catch (_) {
      _setMessage('Could not add the comment');
      return false;
    }
  }

  void _deletePostFromList(int? blogId) {
    BlogPost _blog =
        _blogPostList.firstWhere((element) => element.id == blogId);
    var idx = _blogPostList.indexOf(_blog);
    _blogPostList.removeAt(idx);
    notifyListeners();
  }

  void _removeCommentFromCommentList(commentId) {
    _blogPostDetail!.comments!.removeWhere(
      (element) => element.id == commentId,
    );
    notifyListeners();
  }

  void _removeReplyFromCommentList({
    required replyId,
    required commentId,
  }) {
    CommentModel comment = _blogPostDetail!.comments!
        .firstWhere((element) => element.id == commentId);
    comment.replies!.removeWhere((element) => element!.id == replyId);
    notifyListeners();
  }

  void emptydata() {
    _blogPostDetail = null;
    _blogPostList.clear();
    notifyListeners();
  }

  void _addcommentToList(value) {
    _blogPostDetail!.comments!.add(value);
    _blogPostDetail!.totalComment();
    notifyListeners();
  }

  void _addReplyToList({commentId, reply}) {
    CommentModel comment = _blogPostDetail!.comments!
        .firstWhere((element) => element.id == commentId);
    if (comment.replies == null) {
      comment.replies = reply;
    } else {
      comment.replies!.add(reply);
    }
    notifyListeners();
  }

  void _addPostToList(BlogPost blogPost) {
    _blogPostList.add(blogPost);
    notifyListeners();
  }

  void _setBlogDetail(value) {
    _blogPostDetail = value;
    notifyListeners();
  }

  BlogPost? get getBlogPostDetail => _blogPostDetail;

  void _setBlogList(value) {
    _blogPostList.add(value);
    notifyListeners();
  }

  void _setMessage(value) {
    _errorMessage = value;
    notifyListeners();
  }

  void toggleApproval(BlogPost blogPost) {
    var blogInList = _blogPostList.firstWhere(
      (element) => element.id == blogPost.id,
    );
    blogInList.toggleApproval();
    blogPost.toggleApproval();
    notifyListeners();
  }

  void _setPagination(value) {
    _pagination = value;
    notifyListeners();
  }

  List<BlogPost> get getBlogList => _blogPostList;
  String? get getMessge => _errorMessage;
  Pagination get getPagination => _pagination;
}
