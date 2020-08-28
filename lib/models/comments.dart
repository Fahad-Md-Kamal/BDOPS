import 'package:bdopsApp/models/user.dart';

class CommentModel {
  String url;
  int id;
  String content;
  String blog;
  int parentComment;
  User author;
  int totalReplies;
  String timestamp;

  List<Reply> replies = [];

  CommentModel(
      {this.url,
      this.id,
      this.content,
      this.blog,
      this.parentComment,
      this.author,
      this.totalReplies,
      this.timestamp,
      this.replies});

  CommentModel.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    id = json['id'];
    content = json['content'];
    blog = json['blog'].toString();
    parentComment = json['parent_comment'];
    author = json['author'] != null ? new User.fromJson(json['author']) : null;
    totalReplies = json['total_replies'];
    timestamp = json['timestamp'];
    if (json['replies'] != null) {
      replies = new List<Reply>();
      json['replies'].forEach((v) {
        replies.add(new Reply.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['id'] = this.id;
    data['content'] = this.content;
    data['blog'] = this.blog;
    data['parent_comment'] = this.parentComment;
    data['timestamp'] = this.timestamp;
    if (this.author != null) {
      data['author'] = this.author.toJson();
    }
    data['total_replies'] = this.totalReplies;
    if (this.replies != null) {
      data['replies'] = this.replies.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Reply {
  String url;
  int id;
  String content;
  String blog;
  User author;
  String timestamp;

  Reply({this.url, this.id, this.content, this.blog, this.author});

  Reply.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    id = json['id'];
    content = json['content'];
    timestamp = json['timestamp'];
    blog = json['blog'].toString();
    author = json['author'] != null ? new User.fromJson(json['author']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['id'] = this.id;
    data['content'] = this.content;
    data['blog'] = this.blog;
    data['timestamp'] = this.timestamp;
    if (this.author != null) {
      data['author'] = this.author.toJson();
    }
    return data;
  }
}
