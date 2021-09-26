import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

import 'blog_update_form.dart';

class BlogHeaderSection extends StatelessWidget {
  const BlogHeaderSection({
    Key? key,
    required BlogPost? blogDetail,
  })  : _blogDetail = blogDetail,
        super(key: key);

  final BlogPost? _blogDetail;

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (_, providerData, __) {
        var _authUser = providerData.getAuthUser;

        return Container(
          child: ListTile(
            leading: _blogDetail!.author!.image == null
                ? Icon(
                    FontAwesomeIcons.userAlt,
                    color: Colors.teal,
                    size: 40,
                  )
                : CircleAvatar(
                    backgroundImage: NetworkImage(_blogDetail!.author!.image!),
                    radius: 30.0,
                  ),
            title: Text(
              _blogDetail!.author!.username ?? _blogDetail!.author!.email!,
              style: xAppBardTitle.copyWith(
                fontSize: 15.0,
                color: Colors.teal,
              ),
            ),
            subtitle: Text(_blogDetail!.postedOn!),
            trailing: (_authUser == null)
                ? SizedBox()
                : (_blogDetail!.author!.id == _authUser.id ||
                        _authUser.isStaff == true)
                    ? IconButton(
                        icon: Icon(Icons.more_vert),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text('Choose Action'),
                                actions: [
                                  IconButton(
                                    icon: Icon(
                                      FontAwesomeIcons.trashAlt,
                                      color: Colors.red,
                                    ),
                                    onPressed: () {
                                      Provider.of<ForumProvider>(context,
                                              listen: false)
                                          .deleteBlogPost(_blogDetail!.id);
                                      Navigator.pop(context);
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(
                                      FontAwesomeIcons.edit,
                                      color: Colors.teal,
                                    ),
                                    onPressed: () {
                                      Provider.of<ForumProvider>(
                                        context,
                                        listen: false,
                                      ).fetchSingleBlog(_blogDetail!.id);
                                      Navigator.popAndPushNamed(
                                        context,
                                        BlogPostUpdateView.viewName,
                                      );
                                    },
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      )
                    : SizedBox(),
          ),
        );
      },
    );
  }
}
