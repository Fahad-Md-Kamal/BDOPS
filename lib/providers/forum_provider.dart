import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/services/forum_api_service.dart';
import 'package:flutter/widgets.dart';

class ForumProvider with ChangeNotifier {
  String _errorMessage;
  BlogPost _blogPostDetail = BlogPost();
  List<BlogPost> _blogPostList = [];

  Future<bool> fetchAllBlogs() async {
    try {
      var response = await ForumApiService().getAllPosts();
      List data = response.data;
      data.forEach(
        (blogPost) {
          _setBlogList(BlogPost.fromJson(blogPost));
        },
      );
      _setErrorMessage('Data loaded successfully');
      return true;
    } catch (e) {
      _setErrorMessage('Could not fetch data');
      return false;
    }
  }

  void emptydata() {
    _blogPostDetail = null;
    _blogPostList.clear();
    notifyListeners();
  }

  void _setBlogList(value) {
    _blogPostList.add(value);
    notifyListeners();
  }

  void _setErrorMessage(value) {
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
