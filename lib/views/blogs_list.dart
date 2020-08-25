import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/views/blog_detail.dart';
import 'package:bdopsApp/views/blog_form.dart';
import 'package:bdopsApp/views/login.dart';
import 'package:bdopsApp/widgets/api_fail_view.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class BlogListView extends StatefulWidget {
  static const viewName = 'BlogListView';
  @override
  _BlogListViewState createState() => _BlogListViewState();
}

class _BlogListViewState extends State<BlogListView> {
  bool _searchaMode = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<ForumProvider>().emptydata());
    Future.microtask(() => context.read<ForumProvider>().fetchAllBlogs());
  }

  // TODO: Delete user from the list on Long press

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _searchaMode == false
            ? Text('Forum Gossips')
            : TextField(
                autofocus: true,
                cursorColor: Colors.white,
                onSubmitted: (String value) async {
                  await showDialog<void>(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Thanks!'),
                        content: Text('You typed "$value".'),
                        actions: [
                          FlatButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text('OK'),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: TextStyle(
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  hintText: 'Search . . .',
                  hintStyle: TextStyle(color: Colors.white),
                  border: InputBorder.none,
                ),
              ),
        actions: [
          _searchaMode == false
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      _searchaMode = true;
                    });
                  },
                  icon: Icon(Icons.search),
                )
              : IconButton(
                  onPressed: () {
                    setState(() {
                      _searchaMode = false;
                    });
                  },
                  icon: Icon(
                    Icons.cancel,
                    color: Colors.tealAccent,
                  ),
                ),
          //
          IconButton(
            onPressed: () async {
              var authUser =
                  Provider.of<AuthProvider>(context, listen: false).getAuthUser;
              if (authUser == null) {
                await showDialog<void>(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text(
                        'Log In Required',
                        style: xAppBardTitle,
                      ),
                      content: Text('Please, Login first to write a post.'),
                      actions: [
                        FlatButton(
                          color: Colors.orange.shade100,
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            'Cancel',
                            style: xHighligtedText,
                          ),
                        ),
                        FlatButton(
                          color: Colors.teal.shade100,
                          onPressed: () {
                            Navigator.pushNamed(context, LoginView.viewName);
                          },
                          child: const Text(
                            'Login',
                            style: xHighligtedText,
                          ),
                        ),
                      ],
                    );
                  },
                );
              } else {
                Navigator.pushNamed(context, BlogPostCreateView.viewName);
              }
            },
            icon: Icon(
              FontAwesomeIcons.comments,
              size: 40.0,
            ),
          ),
          SizedBox(
            width: 30.0,
          )
        ],
      ),
      drawer: AppSideNav(),
      body: BlogPostListView(),
    );
  }
}

class BlogPostListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<ForumProvider>(
      builder: (_, providerData, __) {
        var _blogPostList = providerData.getBlogList;
        return _blogPostList == null
            ? ApiFailedData(message: providerData.getMessge)
            : ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                itemCount: _blogPostList.length,
                itemBuilder: (context, index) {
                  BlogPost _blogPost = _blogPostList[index];
                  return GestureDetector(
                    onTap: () {
                      providerData.fetchSingleBlog(_blogPost.id);
                      Navigator.pushNamed(
                        context,
                        BlogPostDetailView.viewName,
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 5.0,
                      ),
                      child: Card(
                        elevation: 3.0,
                        child: Column(
                          children: [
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
                                          offset: Offset(0, 1)),
                                    ],
                                  ),
                                  child: _blogPost.author.image == null
                                      ? Icon(
                                          FontAwesomeIcons.userCircle,
                                          size: 55.0,
                                          color: Colors.teal,
                                        )
                                      : CircleAvatar(
                                          backgroundImage: NetworkImage(
                                              _blogPost.author.image),
                                          radius: 30.0,
                                        ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _blogPost.author.email,
                                      style: xAppBardTitle.copyWith(
                                        fontSize: 15.0,
                                        color: Colors.teal.shade800,
                                      ),
                                    ),
                                    Text(
                                      _blogPost.timestamp,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            ReUseAbleSeperator(),
                            Text(
                              _blogPost.title,
                              style: xAppBardTitle.copyWith(
                                fontSize: 18.0,
                                color: Colors.orange.shade600,
                              ),
                            ),
                            ReUseAbleSeperator(),
                            _blogPost.contentImage != null
                                ? Column(
                                    children: <Widget>[
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 5.0, horizontal: 5.0),
                                        child: Image.network(
                                            _blogPost.contentImage),
                                      ),
                                    ],
                                  )
                                : Container(),
                            _blogPost.content != null
                                ? Container(
                                    padding: const EdgeInsets.all(10.0),
                                    margin: EdgeInsets.symmetric(vertical: 5.0),
                                    child: Text(_blogPost.content),
                                  )
                                : Container(),
                            _blogPost.totalComments > 0
                                ? Container(
                                    padding: EdgeInsets.only(
                                        right: 20.0, bottom: 5.0),
                                    alignment: Alignment.topRight,
                                    child: Text(
                                      'Replies ( ${_blogPost.totalComments.toString()} )',
                                      style: xAppBardTitle.copyWith(
                                        fontSize: 15.0,
                                        color: Colors.orange.shade700,
                                      ),
                                    ),
                                  )
                                : Container(),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
      },
    );
  }
}
