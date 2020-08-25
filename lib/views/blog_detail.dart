import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/models/comments.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/shared/ScreenArguments.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/views/blog_form.dart';
import 'package:bdopsApp/views/blogs_list.dart';
import 'package:bdopsApp/widgets/two_button_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class BlogPostDetailView extends StatelessWidget {
  static String viewName = 'BlogPostDetailView';
  @override
  Widget build(BuildContext context) {
    return Consumer<ForumProvider>(
      builder: (__, providerData, _) {
        var _blogDetail = providerData.getBlogPostDetail;

        return Scaffold(
          appBar: AppBar(
            title: Text('Blog Detail'),
            centerTitle: true,
          ),
          body: providerData.getBlogPostDetail == null
              ? Center(
                  child: Container(
                    child: SpinKitDoubleBounce(
                      color: Colors.orange,
                      size: 150,
                    ),
                  ),
                )
              : SingleChildScrollView(
                  physics: ScrollPhysics(),
                  child: Column(
                    children: <Widget>[
                      Card(
                        margin: EdgeInsets.symmetric(
                            horizontal: 10.0, vertical: 10.0),
                        elevation: 4.0,
                        child: Column(
                          children: <Widget>[
                            BlogHeaderSection(blogDetail: _blogDetail),
                            ReUseAbleSeperator(),
                            _blogDetail.contentImage != null
                                ? Column(
                                    children: <Widget>[
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 5.0, horizontal: 5.0),
                                        child: Image.network(
                                            _blogDetail.contentImage),
                                      ),
                                    ],
                                  )
                                : Container(),
                            _blogDetail.content != null
                                ? Container(
                                    padding: const EdgeInsets.all(10.0),
                                    margin: EdgeInsets.symmetric(vertical: 5.0),
                                    child: Text(_blogDetail.content),
                                  )
                                : Container(),
                          ],
                        ),
                      ),
                      Icon(
                        FontAwesomeIcons.comments,
                        color: Colors.teal.shade700,
                        size: 50.0,
                      ),
                      CommentsSection(blogDetail: _blogDetail)
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class BlogHeaderSection extends StatelessWidget {
  const BlogHeaderSection({
    Key key,
    @required BlogPost blogDetail,
  })  : _blogDetail = blogDetail,
        super(key: key);

  final BlogPost _blogDetail;

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (_, providerData, __) {
        var _authUser = providerData.getAuthUser;
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.all(6.0),
              margin: EdgeInsets.only(right: 20.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(80.0),
                boxShadow: [
                  BoxShadow(
                      color: Colors.teal.withOpacity(.2),
                      blurRadius: 10,
                      spreadRadius: 0.1,
                      offset: Offset(0, 1)),
                ],
              ),
              child: CircleAvatar(
                backgroundImage: NetworkImage(_blogDetail.author.image),
                radius: 30.0,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _blogDetail.author.email,
                  style: xAppBardTitle.copyWith(
                    fontSize: 15.0,
                    color: Colors.teal.shade800,
                  ),
                ),
                SizedBox(height: 5.0),
                Text(_blogDetail.timestamp),
              ],
            ),
            (_authUser != null && _authUser.id == _blogDetail.author.id) ||
                    (_authUser != null && _authUser.isStaff == true)
                ? IconButton(
                    icon: Icon(Icons.more_vert),
                    onPressed: () async {
                      await showDialog<void>(
                        context: context,
                        builder: (BuildContext context) {
                          return TwoButtonConfirmationDialog(
                            dialogTitle: 'Please Select an action',
                            redBtnTitle: 'Delete Post',
                            tealBtnTitle: 'Update Post',
                            redBtnOnpress: () async {
                              Provider.of<ForumProvider>(
                                context,
                                listen: false,
                              ).deleteBlogPost(_blogDetail.id);
                            },
                            tealBtnOnpress: () {
                              Navigator.pushNamed(
                                context,
                                BlogPostCreateView.viewName,
                                arguments: ScreenArguments(update: true),
                              );
                            },
                          );
                        },
                      );
                    },
                  )
                : Container(width: 100),
          ],
        );
      },
    );
  }
}

class CommentsSection extends StatelessWidget {
  const CommentsSection({
    Key key,
    @required BlogPost blogDetail,
  })  : _blogDetail = blogDetail,
        super(key: key);

  final BlogPost _blogDetail;

  @override
  Widget build(BuildContext context) {
    return Consumer<ForumProvider>(
      builder: (_, providerData, __) {
        return ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: providerData.getCommentList.length,
          itemBuilder: (context, index) {
            var comment = providerData.getCommentList[index];

            return Card(
              margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
              elevation: 10.0,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(6.0),
                          margin: EdgeInsets.only(right: 20.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(80.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.teal.withOpacity(.2),
                                blurRadius: 10,
                                spreadRadius: 0.1,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: _blogDetail.author.image != null
                              ? Icon(
                                  FontAwesomeIcons.userCircle,
                                  size: 40.0,
                                  color: Colors.teal.shade600,
                                )
                              : CircleAvatar(
                                  backgroundImage:
                                      NetworkImage(comment.author.image),
                                  radius: 30.0,
                                ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              comment.author.email,
                              style: xAppBardTitle.copyWith(
                                fontSize: 15.0,
                                color: Colors.teal.shade800,
                              ),
                            ),
                            Text(
                              '23-August-2020',
                              style: xAppBardTitle.copyWith(
                                fontSize: 12.0,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    ReUseAbleSeperator(),
                    Text(comment.content, style: xHighligtedText),
                    ReUseAbleSeperator(),
                    for (var reply in comment.replies)
                      CommentWidget(reply: reply),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class CommentWidget extends StatelessWidget {
  const CommentWidget({
    Key key,
    @required this.reply,
  }) : super(key: key);

  final Reply reply;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Flexible(
                child: Text(
                  // TODO: Format the Data time
                  'Replied By: ${reply.author.email} on {20-Jun-30} ',
                  style: xHighligtedText.copyWith(
                    color: Colors.orange.shade700,
                  ),
                ),
              ),
            ],
          ),
          Text(reply.content),
          ReUseAbleSeperator(),
        ],
      ),
    );
  }
}
