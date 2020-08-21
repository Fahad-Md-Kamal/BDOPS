import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:flutter/material.dart';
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
                        actions: <Widget>[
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
          RaisedButton.icon(
            onPressed: () {
              // Navigator.pushNamed(context, RegisterView.viewName);
            },
            color: Colors.yellow.shade900,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(100.0),
                topLeft: Radius.circular(100.0),
              ),
            ),
            icon: Icon(
              Icons.reply_all,
              size: 25.0,
              color: Colors.white,
            ),
            label: Text(
              'Announce',
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      drawer: AppSideNav(),
      // body: UsersListView(),
    );
  }
}

class ToggleAbleAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppBar();
  }
}
