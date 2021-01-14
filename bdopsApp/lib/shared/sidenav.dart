import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/casesProvider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/views/authentication/login.dart';
import 'package:bdopsApp/views/authentication/profile.dart';
import 'package:bdopsApp/views/authentication/registration.dart';
import 'package:bdopsApp/views/casesApp/casesChart.dart';
import 'package:bdopsApp/views/casesApp/casesList.dart';
import 'package:bdopsApp/views/chat/chat.dart';
import 'package:bdopsApp/views/chat/specialist_list.dart';
import 'package:bdopsApp/views/cluster_view.dart';
import 'package:bdopsApp/views/donation/donation_session_form.dart';
import 'package:bdopsApp/views/forumApp/blogs_list.dart';
import 'package:bdopsApp/views/patientTracker/patinet_list.dart';
import 'package:bdopsApp/views/userAssignments/assignments_list.dart';
import 'package:bdopsApp/views/users/staff_list.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class AppSideNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(builder: (__, providerData, _) {
      var _authUser = providerData.getAuthUser;

      return Drawer(
        child: ListView(
          children: [
            Container(
              padding: EdgeInsets.only(top: 30.0, bottom: 10.0),
              decoration: BoxDecoration(
                color: Colors.teal,
              ),
              child: providerData.getAuthUser == null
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
                        Navigator.pushNamed(
                          context,
                          Profile.viewName,
                        );
                      },
                      child: Column(
                        children: [
                          providerData.getAuthUser.image == null
                              ? Icon(
                                  FontAwesomeIcons.userAstronaut,
                                  size: 100.0,
                                  color: Colors.white,
                                )
                              : CircleAvatar(
                                  maxRadius: 100.0,
                                  backgroundImage: NetworkImage(
                                      providerData.getAuthUser.image),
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
                            providerData.getAuthUser == null
                                ? 'Guest'
                                : providerData.getAuthUser.username == null
                                    ? providerData.getAuthUser.email
                                    : providerData.getAuthUser.username,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22.0,
                            ),
                          ),
                          SizedBox(height: 10.0),
                          Text(
                            providerData.getAuthUser == null
                                ? 'Please Login'
                                : providerData.getAuthUser.email,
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
              child: providerData.getAuthUser != null
                  ? RaisedButton(
                      color: Colors.yellow.shade700,
                      onPressed: () {
                        providerData.logoutUser();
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
                            Navigator.pushNamed(
                              context,
                              RegisterView.viewName,
                            );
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
                            Navigator.of(context).pushNamed(
                              LoginView.viewName,
                            );
                          },
                        )
                      ],
                    ),
            ),
            SideNavOption(
              navName: 'Cluster',
              iconData: FontAwesomeIcons.map,
              iconColor: Colors.teal,
              onPress: () {
                Navigator.of(context).pushReplacementNamed(
                  ClusterView.viewName,
                );
              },
            ),
            if (_authUser != null)
              SideNavOption(
                navName: 'Cases List',
                iconData: FontAwesomeIcons.bookDead,
                iconColor: Colors.teal,
                onPress: () {
                  Navigator.of(context)
                      .pushReplacementNamed(CaseListView.viewName);
                },
              ),
            if (_authUser != null && _authUser.isAuthority == true)
              SideNavOption(
                navName: 'Staffs',
                iconData: FontAwesomeIcons.users,
                iconColor: Colors.teal,
                onPress: () {
                  Navigator.of(context).pushReplacementNamed(
                    StaffView.viewName,
                  );
                },
              ),
            SideNavOption(
              navName: 'Forum',
              iconData: Icons.forum,
              iconColor: Colors.teal,
              onPress: () {
                Navigator.of(context)
                    .pushReplacementNamed(BlogListView.viewName);
              },
            ),
            if (_authUser != null)
              if (_authUser.isAuthority || _authUser.isStaff)
                SideNavOption(
                  navName: 'Chart',
                  iconData: FontAwesomeIcons.chartBar,
                  iconColor: Colors.teal,
                  onPress: () {
                    Provider.of<CasesProvider>(context, listen: false)
                        .fetchChartData()
                        .then((value) => {
                              Navigator.of(context)
                                  .pushReplacementNamed(CasesChartView.viewName)
                            });
                  },
                ),
            if (_authUser != null)
              if (_authUser.isAuthority || _authUser.isStaff)
                SideNavOption(
                  navName: 'Assignments',
                  iconData: Icons.assignment,
                  iconColor: Colors.teal,
                  onPress: () {
                    Navigator.of(context)
                        .pushReplacementNamed(AssignmentsView.viewName);
                  },
                ),
            SideNavOption(
              navName: 'Donate',
              iconData: FontAwesomeIcons.donate,
              iconColor: Colors.teal,
              onPress: () {
                Navigator.of(context).pushReplacementNamed(
                  DonationSessionFormView.viewName,
                );
              },
            ),
            SideNavOption(
              navName: 'Chat',
              iconData: FontAwesomeIcons.commentMedical,
              iconColor: Colors.teal,
              onPress: () {
                Navigator.of(context).pushReplacementNamed(
                  ChatView.viewName,
                );
              },
            ),
            if (_authUser != null)
              SideNavOption(
                navName: 'Chat',
                iconData: FontAwesomeIcons.commentMedical,
                iconColor: Colors.teal,
                onPress: () {
                  Navigator.of(context)
                      .pushReplacementNamed(SpecialistListView.viewName);
                },
              ),
            if (_authUser != null)
              if (_authUser.isAuthority || _authUser.isStaff)
                SideNavOption(
                  navName: 'Patinet',
                  iconData: Icons.hotel,
                  iconColor: Colors.teal,
                  onPress: () {
                    Navigator.of(context)
                        .pushReplacementNamed(PatientListView.viewName);
                  },
                ),
          ],
        ),
      );
    });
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
