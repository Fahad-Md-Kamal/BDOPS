import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/ScreenArguments.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/widgets/circular_avator.dart';
import 'package:bdopsApp/widgets/form_inputfield.dart';
import 'package:bdopsApp/widgets/readonly_text.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class UserDetailView extends StatefulWidget {
  static const viewName = 'UserListView';

  @override
  _UserDetailViewState createState() => _UserDetailViewState();
}

class _UserDetailViewState extends State<UserDetailView> {
  int _userId;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<UserProvider>().fetchSingeUser(_userId),
    );
  }

  @override
  Widget build(BuildContext context) {
    ScreenArguments _arguments = ModalRoute.of(context).settings.arguments;
    _userId = _arguments.id;
    return Consumer<UserProvider>(
      builder: (context, dataProvider, child) => Scaffold(
          appBar: AppBar(
            title: Text(
              'Profile',
              style: xAppBardTitle,
            ),
            centerTitle: true,
          ),
          body: dataProvider.getUserDetail == null
              ? Container(
                  child: Center(
                    child: SpinKitFadingCircle(
                      color: Colors.orange.shade900,
                      size: 150.0,
                    ),
                  ),
                )
              : UserDetailForm()),
    );
  }
}

class UserDetailForm extends StatelessWidget {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _firstnameController = TextEditingController();
  final TextEditingController _lastnameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (__, dataProvider, _) {
        User _user = dataProvider.getUserDetail;
        _usernameController.text = _user.username;
        _firstnameController.text = _user.firstName;
        _lastnameController.text = _user.lastName;
        return SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            alignment: Alignment.center,
            child: Column(
              children: [
                ReUseableCircularAvaterImage(
                  imageLink: _user.image,
                ),
                SizedBox(height: 10.0),
                ReadOnlyTextField(
                  colors: Colors.teal.shade600,
                  text: _user.email,
                  fontSize: 25.0,
                ),
                SizedBox(height: 10.0),
                ReadOnlyTextField(
                  colors: Colors.grey.shade500,
                  text: 'NID: ' + _user.nid,
                  fontSize: 20.0,
                ),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ReUseableFormInputField(
                        labelText: 'Username',
                        controller: _usernameController,
                        onChanged: (value) {
                          _user.username = _usernameController.text;
                        },
                      ),
                      ReUseableFormInputField(
                        labelText: 'First name',
                        controller: _firstnameController,
                        onSaved: (value) {
                          _user.firstName = _firstnameController.text;
                        },
                        onChanged: (value) {
                          _user.firstName = value;
                        },
                      ),
                      ReUseableFormInputField(
                        labelText: 'Last name',
                        controller: _lastnameController,
                        onChanged: (value) {
                          _user.lastName = _lastnameController.text;
                        },
                      ),
                      _user.isAuthority == false
                          ? Container()
                          : UserPermissions(user: _user),
                      SizedBox(
                        height: 20.0,
                      ),
                      ReUseableRoundedButton(
                        buttonText: 'Update',
                        onPressed: () async {
                          var result = await dataProvider.updateUserDetail(
                            user: _user,
                          );
                          if (result == true) {
                            Fluttertoast.showToast(
                              msg: 'User Detail Updated Successfully',
                              toastLength: Toast.LENGTH_SHORT,
                              gravity: ToastGravity.BOTTOM,
                              timeInSecForIosWeb: 2,
                              backgroundColor: Colors.green,
                              textColor: Colors.white,
                              fontSize: 16.0,
                            );
                          }
                        },
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class UserPermissions extends StatelessWidget {
  const UserPermissions({
    Key key,
    @required this.user,
  }) : super(key: key);

  final User user;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.center,
          color: Colors.teal,
          padding: EdgeInsets.symmetric(vertical: 5.0),
          margin: EdgeInsets.only(top: 20),
          child: Text(
            'Permissions',
            style: xAppBardTitle.copyWith(
              color: Colors.white,
              fontSize: 30.0,
            ),
          ),
        ),
        ReUseableCheckboxTile(
          role: user.isAuthority,
          roleName: 'Authority',
          checkBoxCallback: (checkboxState) {
            Provider.of<UserProvider>(context, listen: false)
                .toggleAuthority(user);
          },
        ),
        ReUseableCheckboxTile(
          role: user.isStaff,
          roleName: 'Staff',
          checkBoxCallback: (checkboxState) {
            Provider.of<UserProvider>(context, listen: false).toggleStaff(user);
          },
        ),
        ReUseableCheckboxTile(
          role: user.isSpecialist,
          roleName: 'Specialist',
          checkBoxCallback: (checkboxState) {
            Provider.of<UserProvider>(context, listen: false)
                .toggleSpecialistUser(user);
          },
        ),
        ReUseableCheckboxTile(
          role: user.isGeneralUser,
          roleName: 'General User',
          checkBoxCallback: (checkboxState) {
            Provider.of<UserProvider>(context, listen: false)
                .toggleGeneralUser(user);
          },
        ),
      ],
    );
  }
}

class ReUseableCheckboxTile extends StatelessWidget {
  ReUseableCheckboxTile({
    @required this.role,
    @required this.roleName,
    this.checkBoxCallback,
  });

  final bool role;
  final String roleName;
  final Function checkBoxCallback;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 10.0),
      leading: Checkbox(
        activeColor: Colors.yellow.shade900,
        value: role,
        onChanged: checkBoxCallback,
      ),
      trailing: Text(
        roleName,
        style: role == true
            ? xSideNavTileText.copyWith(color: Colors.yellow.shade900)
            : xSideNavTileText,
      ),
    );
  }
}
