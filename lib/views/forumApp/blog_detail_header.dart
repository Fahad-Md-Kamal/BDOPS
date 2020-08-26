import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import 'blog_update_form.dart';
import 'blogs_list.dart';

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
                ? Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          FontAwesomeIcons.edit,
                          color: Colors.teal,
                        ),
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            BlogPostUpdateView.viewName,
                          );
                        },
                      ),
                      IconButton(
                        icon: Icon(
                          FontAwesomeIcons.trash,
                          color: Colors.red,
                        ),
                        onPressed: () {
                          Provider.of<ForumProvider>(context, listen: false)
                              .deleteBlogPost(_blogDetail.id);
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            BlogListView.viewName,
                            (route) => false,
                          );
                        },
                      ),
                      SizedBox(width: 10.0),
                    ],
                  )
                : Container(width: 100),
          ],
        );
      },
    );
  }
}
