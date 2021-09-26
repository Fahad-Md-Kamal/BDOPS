import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/pop_comment_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

import 'blog_detail_header.dart';
import 'comments_represent_view.dart';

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
              : ListView(
                  physics: ScrollPhysics(),
                  children: [
                    Card(
                      borderOnForeground: true,
                      margin: EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 10.0),
                      elevation: 2.0,
                      child: Column(
                        children: <Widget>[
                          BlogHeaderSection(blogDetail: _blogDetail),
                          ReUseAbleSeperator(),
                          Text(
                            _blogDetail!.title!,
                            style: xAppBardTitle.copyWith(
                              color: Colors.orange.shade700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          ReUseAbleSeperator(),
                          _blogDetail.contentImage != null
                              ? Column(
                                  children: <Widget>[
                                    Container(
                                      margin: EdgeInsets.symmetric(
                                          vertical: 5.0, horizontal: 5.0),
                                      child: Image.network(
                                          _blogDetail.contentImage!),
                                    ),
                                  ],
                                )
                              : Container(),
                          _blogDetail.content != null
                              ? Container(
                                  padding: const EdgeInsets.all(10.0),
                                  margin: EdgeInsets.symmetric(vertical: 5.0),
                                  child: Text(_blogDetail.content!),
                                )
                              : Container(),
                          Container(
                            margin: EdgeInsets.only(right: 10.0),
                            alignment: Alignment.topRight,
                            child: Provider.of<AuthProvider>(context)
                                        .getAuthUser ==
                                    null
                                ? Container()
                                : RaisedButton.icon(
                                    color: Colors.orange,
                                    onPressed: () {
                                      PopUpDialogForm.popupFormShowDialog(
                                        context,
                                        blogPost: _blogDetail,
                                      );
                                    },
                                    icon: Icon(
                                      Icons.comment,
                                      color: Colors.white,
                                    ),
                                    label: Text(
                                      'Reply',
                                      style: xHighligtedText.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ),
                    if (_blogDetail.comments!.length > 0)
                      for (var comment in _blogDetail.comments!)
                        CommentRepresentation(
                          blogDetail: _blogDetail,
                          comment: comment,
                        )
                  ],
                ),
        );
      },
    );
  }
}
