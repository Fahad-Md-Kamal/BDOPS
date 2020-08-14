import 'package:app/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

String url =
    'https://scontent.fdac92-1.fna.fbcdn.net/v/t1.0-9/81274313_2713009075458374_1342617067471241216_n.jpg?_nc_cat=110&_nc_sid=85a577&_nc_ohc=WCc-sPmvLRAAX-fidrO&_nc_ht=scontent.fdac92-1.fna&oh=54f9026cadc838876ef38429e3a4a40b&oe=5F5B046A';

class SideNavDrawer extends StatelessWidget {
  final bool loggedIn = true;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          Container(
            padding: EdgeInsets.only(
              left: 20.0,
              right: 20.0,
              top: 10.0,
              bottom: 20.0,
            ),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.teal,
            ),
            child:
                // Wrap(
                //   children: [
                //     Icon(
                //       FontAwesomeIcons.userAstronaut,
                //       size: 70.0,
                //       color: Colors.white,
                //     ),
                //     SizedBox(width: 10.0),
                //     Padding(
                //       padding: EdgeInsets.only(top: 25.0),
                //       child: Text(
                //         'BDOPS',
                //         style: TextStyle(
                //           color: Colors.white,
                //           fontSize: 50.0,
                //           fontWeight: FontWeight.w900,
                //         ),
                //       ),
                //     ),
                //   ],
                // ),
                Column(
              children: [
                // ################ Check User State and Modify it
                // Wrap(
                //   alignment: WrapAlignment.center,
                //   children: [
                //     Icon(
                //       FontAwesomeIcons.userAstronaut,
                //       size: 100.0,
                //       color: Colors.white,
                //     ),
                //     Divider(
                //       height: 15.0,
                //     ),
                //     Text(
                //       'faahad.hossain@gmail.com',
                //       style: TextStyle(
                //         color: Colors.white,
                //         fontSize: 18.0,
                //       ),
                //     ),
                //   ],
                // ),
                // ################# Either Top One or the Bottom one
                Column(
                  // alignment: WrapAlignment.center,
                  children: [
                    CircleAvatar(
                      maxRadius: 100.0,
                      backgroundImage: NetworkImage(url),
                    ),
                    SizedBox(height: 10.0),
                    Icon(
                      FontAwesomeIcons.eye,
                      size: 30.0,
                      color: Colors.yellow.shade700,
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      'faahad.hossain@gmail.com',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 5.0),
                    Text(
                      'NID: 1234567891234',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    SidebySideButton(
                      buttonColor: Colors.yellow.shade700,
                      buttonText: 'Sign Up',
                      iconAndTextColor: Colors.white,
                      iconData: FontAwesomeIcons.userTag,
                      onPressed: () {},
                    ),
                    SidebySideButton(
                      buttonColor: Colors.teal,
                      buttonText: 'Log In',
                      iconAndTextColor: Colors.white,
                      iconData: FontAwesomeIcons.signInAlt,
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, LoginView.routeName);
                      },
                    ),
                  ],
                ),
                SidebySideButton(
                  buttonColor: Colors.orange.shade900,
                  buttonText: 'Log Out',
                  iconAndTextColor: Colors.white,
                  iconData: FontAwesomeIcons.signOutAlt,
                  onPressed: () {},
                ),
                Divider(
                  thickness: 5,
                  color: Colors.grey,
                ),
                SizedBox(height: 10.0),
                SidebySideButton(
                  buttonColor: Colors.white,
                  buttonText: 'Cluster',
                  iconAndTextColor: Colors.teal.shade600,
                  iconData: FontAwesomeIcons.signOutAlt,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SidebySideButton extends StatelessWidget {
  const SidebySideButton({
    @required this.buttonColor,
    @required this.buttonText,
    @required this.iconAndTextColor,
    @required this.iconData,
    @required this.onPressed,
  });

  final Color buttonColor;
  final String buttonText;
  final IconData iconData;
  final Color iconAndTextColor;
  final Function onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: 5,
        bottom: 5.0,
      ),
      child: RaisedButton.icon(
        color: buttonColor,
        onPressed: onPressed,
        icon: Icon(
          iconData,
          color: iconAndTextColor,
        ),
        padding: EdgeInsets.all(15),
        label: Text(
          buttonText,
          style: TextStyle(
            color: iconAndTextColor,
            fontSize: 22.0,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
