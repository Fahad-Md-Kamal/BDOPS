import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/ScreenArguments.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/views/authentication/registration.dart';
import 'package:bdopsApp/views/users/user_detail.dart';
import 'package:bdopsApp/widgets/api_fail_view.dart';
import 'package:bdopsApp/widgets/readonly_text.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class StaffView extends StatefulWidget {
  static const viewName = 'StaffView';

  @override
  _StaffViewState createState() => _StaffViewState();
}

class _StaffViewState extends State<StaffView> {
  bool _searchaMode = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<UserProvider>().emptydata());
    Future.microtask(() => context.read<UserProvider>().fetchUsersList());
  }

  // TODO: Delete user from the list on Long press

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _searchaMode == false
            ? Text('User\s List')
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
              Navigator.pushNamed(context, RegisterView.viewName);
            },
            color: Colors.yellow.shade900,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(100.0),
                topLeft: Radius.circular(100.0),
              ),
            ),
            icon: Icon(
              Icons.add,
              size: 25.0,
              color: Colors.white,
            ),
            label: Text(
              'Add User',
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
      body: UsersListView(),
    );
  }
}

class UsersListView extends StatefulWidget {
  @override
  _UsersListViewState createState() => _UsersListViewState();
}

class _UsersListViewState extends State<UsersListView> {
  ScrollController _scrollController = ScrollController();
  Pagination _pagination = Pagination();
  int currentItem = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.maxScrollExtent ==
          _scrollController.position.pixels) {
        currentItem += 5;
        if (currentItem < _pagination.count!) {
          Provider.of<UserProvider>(
            context,
            listen: false,
          ).fetchUsersList(
            limit: 1,
            offset: currentItem,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (_, providerData, __) {
        var _userList = providerData.getUsersList;
        _pagination = providerData.getUserPagination;

        return _userList == null
            ? ApiFailedData(message: providerData.getMessage)
            : ListView.builder(
                controller: _scrollController,
                padding: EdgeInsets.symmetric(vertical: 20.0),
                itemCount: _userList.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        UserDetailView.viewName,
                        arguments: ScreenArguments(
                          id: _userList[index].id,
                        ),
                      );
                    },
                    child: Card(
                      elevation: 7.0,
                      shadowColor: Colors.teal.shade300,
                      margin: EdgeInsets.symmetric(
                        vertical: 5.0,
                        horizontal: 15.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            height: 110.0,
                            padding: EdgeInsets.symmetric(vertical: 10.0),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(80.0)),
                              boxShadow: [
                                _userList[index].image == null
                                    ? BoxShadow(
                                        color: Colors.white.withOpacity(0.5),
                                        spreadRadius: 1,
                                        blurRadius: 13,
                                        offset: Offset(0, 10),
                                      )
                                    : BoxShadow(
                                        color: Colors.teal.withOpacity(0.3),
                                        spreadRadius: 3.0,
                                        blurRadius: 99.0,
                                        offset: Offset(0, 1),
                                      ),
                              ],
                            ),
                            child: _userList[index].image == null
                                ? Padding(
                                    padding: EdgeInsets.only(left: 30.0),
                                    child: Icon(
                                      FontAwesomeIcons.userAlt,
                                      size: 50.0,
                                      color: Colors.teal.shade300,
                                    ),
                                  )
                                : CircleAvatar(
                                    maxRadius: 45,
                                    backgroundImage:
                                        NetworkImage(_userList[index].image!),
                                  ),
                          ),
                          SizedBox(width: 30.0),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ReadOnlyTextField(
                                  text: _userList[index].email,
                                  fontSize: 18.0,
                                  colors: Colors.teal),
                              SizedBox(height: 10.0),
                              ReadOnlyTextField(
                                  text: _userList[index].nid,
                                  fontSize: 15.0,
                                  colors: Colors.grey),
                            ],
                          )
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
