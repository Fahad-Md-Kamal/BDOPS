import 'package:bdopsApp/providers/userProvider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/views/cluster_view.dart';
import 'package:bdopsApp/views/login.dart';
import 'package:bdopsApp/views/profile.dart';
import 'package:bdopsApp/views/registration.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

String img =
    'https://scontent.fdac92-1.fna.fbcdn.net/v/t1.0-1/p160x160/81274313_2713009075458374_1342617067471241216_n.jpg?_nc_cat=110&_nc_sid=dbb9e7&_nc_ohc=sKljpgJAnN8AX9_f6gU&_nc_ht=scontent.fdac92-1.fna&_nc_tp=6&oh=edbcad16bb6a338788eb95ed1938a439&oe=5F4D2D53';

class AppSideNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, providerData, _) => Drawer(
          child: ListView(
        children: [
          Container(
            padding: EdgeInsets.only(top: 30.0, bottom: 10.0),
            decoration: BoxDecoration(
              color: Colors.teal,
            ),
            child: providerData.getAuthUser() == null
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        FontAwesomeIcons.userAstronaut,
                        size: 40.0,
                        color: Colors.white,
                      ),
                      SizedBox(
                        width: 20.0,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: Text(
                          'BDOPS',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 50.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  )
                : GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(context, Profile.viewName);
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          maxRadius: 100.0,
                          backgroundImage: NetworkImage(
                              providerData.getAuthUser().profilePic),
                        ),
                        Container(
                          padding: EdgeInsets.only(left: 100.0),
                          child: Icon(
                            FontAwesomeIcons.eye,
                            size: 30.0,
                            color: Colors.yellow,
                          ),
                        ),
                        SizedBox(height: 15.0),
                        Text(
                          providerData.getAuthUser() == null
                              ? 'Guest'
                              : providerData.getAuthUser().username == null
                                  ? providerData.getAuthUser().email
                                  : providerData.getAuthUser().username,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22.0,
                          ),
                        ),
                        SizedBox(height: 10.0),
                        Text(
                          providerData.getAuthUser() == null
                              ? 'Please Login'
                              : providerData.getAuthUser().email,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.0,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: providerData.getAuthUser() != null
                ? RaisedButton(
                    color: Colors.yellow.shade700,
                    onPressed: () {
                      providerData.logoutUser();
                      Fluttertoast.showToast(
                        msg: providerData.getMessage(),
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        timeInSecForIosWeb: 2,
                        backgroundColor: Colors.yellow.shade800,
                        textColor: Colors.white,
                        fontSize: 16.0,
                      );
                      Navigator.pushReplacementNamed(
                          context, LoginView.viewName);
                    },
                    child: Text(
                      'Log out',
                      style: xSideNavbuttonText,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RaisedButton(
                        color: Colors.yellow.shade700,
                        onPressed: () {
                          Navigator.pushReplacementNamed(
                              context, RegisterView.viewName);
                        },
                        child: Text(
                          'Sign UP',
                          style: xSideNavbuttonText,
                        ),
                      ),
                      RaisedButton(
                        color: Colors.teal,
                        child: Text(
                          'Log In',
                          style: xSideNavbuttonText,
                        ),
                        onPressed: () {
                          Navigator.of(context)
                              .pushReplacementNamed(LoginView.viewName);
                        },
                      )
                    ],
                  ),
          ),
          SideNavOption(
            navName: 'Cluster',
            iconData: Icons.map,
            iconColor: Colors.teal,
            onPress: () {
              Navigator.of(context).pushReplacementNamed(ClusterView.viewName);
            },
          ),
        ],
      )),
    );
  }
}

class SideNavOption extends StatelessWidget {
  final IconData iconData;
  final Color iconColor;
  final String navName;
  final Function onPress;

  SideNavOption({
    @required this.iconData,
    @required this.iconColor,
    @required this.navName,
    this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 50.0),
      selected: true,
      onTap: onPress,
      leading: Icon(
        iconData,
        color: iconColor,
      ),
      title: Text(
        navName,
        style: xSideNavTileText,
      ),
    );
  }
}
