import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/models/comments.dart';
import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PopUpDialogForm {
  static Future popupFormShowDialog(
    BuildContext context, {
    @required BlogPost blogPost,
    CommentModel parentCommentModel,
  }) {
    final _formKey = GlobalKey<FormState>();
    String _commentText;
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Stack(
            overflow: Overflow.visible,
            children: <Widget>[
              Positioned(
                right: -40.0,
                top: -40.0,
                child: InkResponse(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: CircleAvatar(
                    child: Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                    backgroundColor: Colors.red,
                  ),
                ),
              ),
              Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      'Write Your Comments',
                      style: xHighligtedText,
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: TextFormField(
                        autofocus: true,
                        keyboardType: TextInputType.multiline,
                        maxLines: null,
                        validator: (value) {
                          if (value.isEmpty) {
                            return 'Field Empty';
                          }
                        },
                        onSaved: (newValue) {
                          _commentText = newValue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: RaisedButton(
                        color: Colors.orange.shade800,
                        child: Text(
                          "Submit",
                          style: xAppBardTitle.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        onPressed: () async {
                          if (_formKey.currentState.validate()) {
                            _formKey.currentState.save();
                            await Provider.of<ForumProvider>(context,
                                    listen: false)
                                .createComment(
                              blogPost: blogPost,
                              commentText: _commentText,
                              parentComment: parentCommentModel,
                            );
                            Navigator.pop(context);
                          }
                        },
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
