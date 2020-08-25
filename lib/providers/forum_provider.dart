import 'dart:io';

import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/models/comments.dart';
import 'package:bdopsApp/services/forum_api_service.dart';
import 'package:flutter/widgets.dart';

class ForumProvider with ChangeNotifier {
  String _errorMessage;
  BlogPost _blogPostDetail = BlogPost();
  List<BlogPost> _blogPostList = [];

  CommentModel _commentDetail = CommentModel();
  List<CommentModel> _commentList = [];

  Future<bool> fetchAllBlogs() async {
    try {
      var response = await ForumApiService().getAllPosts();
      List data = response.data;
      data.forEach(
        (blogPost) {
          _setBlogList(BlogPost.fromJson(blogPost));
        },
      );
      _setMessage('Data loaded successfully');
      return true;
    } catch (e) {
      _setMessage('Could not fetch data');
      return false;
    }
  }

  Future<bool> fetchSingleBlog(blogId) async {
    List<CommentModel> comments = [];
    try {
      var response = await ForumApiService().getAPost(blogId);

      BlogPost _blog = (BlogPost.fromJson(response.data));
      for (var comment in _blog.comments) {
        comments.add(comment);
      }
      _setBlogDetail(_blog);
      _setCommentList(comments);

      _setMessage('Blog Detail Fetched');
      return true;
    } catch (e) {
      _setMessage('Could not fetch data');
      return false;
    }
  }

  Future<bool> createABlogPost(BlogPost blogPost, File image) async {
    try {
      var response = await ForumApiService().createBlogPost(
        blogPost: blogPost,
        image: image,
      );
      _setBlogDetail(BlogPost.fromJson(response.data));
      return true;
    } catch (e) {
      _setMessage('Could not Create Blog post because of $e');
      print(e);
      return false;
    }
  }

  Future<bool> updateBlogPost(BlogPost blogPost, File image) async {
    try {
      var response = await ForumApiService().updateBlogPost(
        blogPost: blogPost,
        image: image,
      );
      _setBlogDetail(BlogPost.fromJson(response.data));
      return true;
    } catch (e) {
      _setMessage('Could not Update Blog post because of $e');
      print(e);
      return false;
    }
  }

  Future<bool> deleteBlogPost(blogId) async {
    try {
      await ForumApiService().deleteBlogPost(blogId);
      return true;
    } catch (e) {
      _setMessage('Could not Update Blog post because of $e');
      print(e);
      return false;
    }
  }

  void emptydata() {
    _blogPostDetail = null;
    _blogPostList.clear();
    notifyListeners();
  }

  void _setCommentList(value) {
    _commentList = value;

    notifyListeners();
  }

  List<CommentModel> get getCommentList => _commentList;

  void _setBlogDetail(value) {
    _blogPostDetail = value;
    notifyListeners();
  }

  BlogPost get getBlogPostDetail => _blogPostDetail;

  void _setBlogList(value) {
    _blogPostList.add(value);
    notifyListeners();
  }

  void _setMessage(value) {
    _errorMessage = value;
    notifyListeners();
  }

  List<BlogPost> get getBlogList => _blogPostList;
  String get getMessge => _errorMessage;
}

// data.forEach(
//       (element) {
//         print(BlogPost.fromJson(element).totalComments);
//         // for (CommentModel c in BlogPost.fromJson(element).comments) {
//         //   print('Comment id: ------ ' + c.id.toString());
//         //   print('Comment content: ------ ' + c.content);
//         //   print('Commentor : ------ ' + c.author.email);
//         //   for (Reply r in c.replies) {
//         //     print('Replay content: ------ ' + r.content);
//         //     print('Replayor : ------ ' + r.author.email);
//         //   }
//         // }
//       },
//     );
