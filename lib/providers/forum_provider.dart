import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/models/comments.dart';
import 'package:bdopsApp/services/forum_api_service.dart';
import 'package:flutter/widgets.dart';

class ForumProvider with ChangeNotifier {
  BlogPost _blogPostDetail = BlogPost();
  CommentModel _commentModel = CommentModel();
  List<BlogPost> _blogPostList = [];
  Reply _replyDetail = Reply();
  List<CommentModel> _commentModelList = [];
  List<Reply> _replyList = [];

  Future<bool> fetchAllBlogs() async {
    var response = await ForumApiService().getAllPosts();

    List data = response.data;
    data.forEach(
      (element) {
        for (CommentModel c in BlogPost.fromJson(element).comments) {
          print('Comment id: ------ ' + c.id.toString());
          print('Comment content: ------ ' + c.content);
          print('Commentor : ------ ' + c.author.email);
          for (Reply r in c.replies) {
            print('Replay content: ------ ' + r.content);
            print('Replayor : ------ ' + r.author.email);
          }
        }
      },
    );
  }
}
