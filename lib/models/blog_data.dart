import 'dart:io';

import 'package:bdopsApp/models/comments.dart';
import 'package:bdopsApp/models/user.dart';

class BlogPost {
  String url;
  int id;
  String title;
  String content;
  String contentImage;
  bool isApproved;
  String updatedOn;
  String timestamp;
  int postedSince;
  User author;
  int totalComments;
  List<CommentModel> comments = [];

  BlogPost(
      {this.url,
      this.id,
      this.title,
      this.content,
      this.contentImage,
      this.isApproved,
      this.updatedOn,
      this.timestamp,
      this.postedSince,
      this.author,
      this.totalComments,
      this.comments});

  BlogPost.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    id = json['id'];
    title = json['title'];
    content = json['content'];
    contentImage = json['content_image'];
    isApproved = json['is_approved'];
    updatedOn = json['updated_on'];
    timestamp = json['timestamp'];
    postedSince = json['posted_since'];
    author = json['author'] != null ? new User.fromJson(json['author']) : null;
    totalComments = json['total_comments'];
    if (json['comments'] != null) {
      comments = new List<CommentModel>();
      json['comments'].forEach((v) {
        comments.add(new CommentModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['id'] = this.id;
    data['title'] = this.title;
    data['content'] = this.content;
    data['content_image'] = this.contentImage;
    data['is_approved'] = this.isApproved;
    data['updated_on'] = this.updatedOn;
    data['timestamp'] = this.timestamp;
    data['posted_since'] = this.postedSince;
    if (this.author != null) {
      data['author'] = this.author.toJson();
    }
    data['total_comments'] = this.totalComments;
    if (this.comments != null) {
      data['comments'] = this.comments.map((v) => v.toJson()).toList();
    }
    return data;
  }

  void totalComment() {
    this.totalComments = this.comments.length;
  }

  void toggleApproval() {
    this.isApproved = !this.isApproved;
  }
}
