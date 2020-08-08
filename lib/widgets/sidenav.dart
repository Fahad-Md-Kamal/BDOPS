import 'package:bdopsApp/providers/userProvider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/views/cluster_view.dart';
import 'package:bdopsApp/views/login.dart';
import 'package:bdopsApp/views/registration.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

String img =
    'https://scontent.fdac92-1.fna.fbcdn.net/v/t1.0-1/p160x160/81274313_2713009075458374_1342617067471241216_n.jpg?_nc_cat=110&_nc_sid=dbb9e7&_nc_ohc=sKljpgJAnN8AX9_f6gU&_nc_ht=scontent.fdac92-1.fna&_nc_tp=6&oh=edbcad16bb6a338788eb95ed1938a439&oe=5F4D2D53';

class AppSideNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, authData, _) => Drawer(
          child: ListView(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Colors.teal),
            accountName: Text(authData.getAuthUser() == null
                ? 'Guest'
                : authData.getAuthUser().username == null
                    ? authData.getAuthUser().email
                    : authData.getAuthUser().username),
            accountEmail: Text(authData.getAuthUser() == null
                ? 'Please Login'
                : authData.getAuthUser().email),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage(img),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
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
