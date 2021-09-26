import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/models/comments.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/pop_comment_form.dart';
import 'package:bdopsApp/widgets/confirmation_dialog.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class CommentRepresentation extends StatelessWidget {
  const CommentRepresentation({
    Key? key,
    required BlogPost? blogDetail,
    required this.comment,
  })  : _blogDetail = blogDetail,
        super(key: key);

  final BlogPost? _blogDetail;
  final CommentModel comment;

  @override
  Widget build(BuildContext context) {
    var _authUser = Provider.of<AuthProvider>(context).getAuthUser;
    return GestureDetector(
      onTap: () {},
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
        elevation: 2.0,
        child: Padding(
          padding: EdgeInsets.all(8.0),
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
                          color: _blogDetail!.author!.image == null
                              ? Colors.white
                              : Colors.teal.withOpacity(.2),
                          blurRadius: 10,
                          spreadRadius: 0.1,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: _blogDetail!.author!.image == null
                        ? Icon(
                            FontAwesomeIcons.userAlt,
                            size: 40.0,
                            color: Colors.teal.shade600,
                          )
                        : CircleAvatar(
                            backgroundImage: NetworkImage(
                              comment.author!.image!,
                            ),
                            radius: 30.0,
                          ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        comment.author!.email!,
                        style: xAppBardTitle.copyWith(
                          fontSize: 15.0,
                          color: Colors.teal.shade800,
                        ),
                      ),
                      // Text(
                      //   comment.postedOn == null ? comment.postedOn : '',
                      //   style: xAppBardTitle.copyWith(
                      //     fontSize: 12.0,
                      //     color: Colors.grey,
                      //   ),
                      // ),
                    ],
                  ),
                ],
              ),
              Text(comment.content!, style: xHighligtedText),
              ReUseAbleSeperator(),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (_authUser != null &&
                          (_authUser.id == comment.author!.id ||
                              _authUser.isAuthority == true))
                        IconButton(
                          onPressed: () {
                            ConfirmationDialog.confirmationDialog(
                              dialogTitle: 'Confirm !!',
                              dialogContent:
                                  'Do You really want to delete to Comment ?',
                              context: context,
                              redButtonPress: () {
                                Provider.of<ForumProvider>(context,
                                        listen: false)
                                    .deleteComment(comment.id);
                                Navigator.pop(context);
                              },
                            );
                          },
                          icon: Icon(
                            FontAwesomeIcons.trashAlt,
                            color: Colors.red,
                          ),
                        ),
                      if (_authUser != null)
                        IconButton(
                          icon: Icon(
                            FontAwesomeIcons.commentDots,
                            color: Colors.teal,
                          ),
                          onPressed: () {
                            PopUpDialogForm.popupFormShowDialog(
                              context,
                              blogPost: _blogDetail,
                              parentCommentModel: comment,
                            );
                          },
                        ),
                    ],
                  ),
                  ReUseAbleSeperator(),
                ],
              ),
              if (comment.replies != null)
                for (var reply in comment.replies!)
                  RepliesRepresentation(
                    reply: reply,
                    comment: comment,
                  )
            ],
          ),
        ),
      ),
    );
  }
}

class RepliesRepresentation extends StatelessWidget {
  const RepliesRepresentation({
    Key? key,
    required this.reply,
    required this.comment,
  }) : super(key: key);

  final Reply? reply;
  final CommentModel comment;

  @override
  Widget build(BuildContext context) {
    var _authUser = Provider.of<AuthProvider>(context).getAuthUser;
    return Padding(
      padding: EdgeInsets.only(left: 30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Flexible(
                child: Text(
                  // TODO: Format the Data time
                  'Replied By: ${reply!.author!.email} \nOn: ${reply!.postedOn}',
                  style: xHighligtedText.copyWith(
                    color: Colors.orange.shade700,
                  ),
                ),
              ),
            ],
          ),
          ReUseAbleSeperator(),
          Text(reply!.content!),
          ReUseAbleSeperator(),
          if (_authUser != null &&
              (_authUser.id == reply!.author!.id ||
                  _authUser.isAuthority == true))
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          content: Text(
                            'Delete Reply ?',
                            style: xHighligtedText.copyWith(
                              color: Colors.teal,
                            ),
                          ),
                          actions: [
                            IconButton(
                              icon: Icon(
                                FontAwesomeIcons.trash,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                Provider.of<ForumProvider>(
                                  context,
                                  listen: false,
                                ).deleteReply(
                                  commentId: comment.id,
                                  replyId: reply!.id,
                                );
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text(
                    'Delete',
                    style: xHighligtedText.copyWith(
                      color: Colors.red,
                      fontSize: 15.0,
                    ),
                  ),
                ),
                ReUseAbleSeperator(),
              ],
            ),
        ],
      ),
    );
  }
}
