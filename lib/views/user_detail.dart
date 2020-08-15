import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/ScreenArguments.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/widgets/circular_avator.dart';
import 'package:bdopsApp/widgets/form_inputfield.dart';
import 'package:bdopsApp/widgets/readonly_text.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:bdopsApp/widgets/sidenav.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';

class UserDetailView extends StatefulWidget {
  static const viewName = 'UserListView';
  UserDetailView({int id});

  @override
  _UserDetailViewState createState() => _UserDetailViewState();
}

class _UserDetailViewState extends State<UserDetailView> {
  User _user;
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
    setState(() {
      _user = Provider.of<UserProvider>(context).getUserDetail;
    });
    return Consumer<UserProvider>(
      builder: (context, dataProvider, child) => Scaffold(
          appBar: AppBar(
            title: Text(
              'B-DOPS',
              style: xAppBardTitle,
            ),
            centerTitle: true,
          ),
          drawer: AppSideNav(),
          body: _user == null
              ? Container(
                  child: Center(
                    child: SpinKitFadingCircle(
                      color: Colors.orange.shade900,
                      size: 150.0,
                    ),
                  ),
                )
              : UserDetailForm(user: _user)),
    );
  }
}

class UserDetailForm extends StatelessWidget {
  UserDetailForm({@required this.user});

  final User user;

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _firstnameController = TextEditingController();
  final TextEditingController _lastnameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    _usernameController.text = user.username;
    _firstnameController.text = user.firstName;
    _lastnameController.text = user.lastName;
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        alignment: Alignment.center,
        child: Column(
          children: [
            ReUseableCircularAvaterImage(
              imageLink: user.image,
            ),
            SizedBox(height: 10.0),
            ReadOnlyTextField(
              colors: Colors.teal.shade600,
              text: user.email,
              fontSize: 30.0,
            ),
            SizedBox(height: 10.0),
            ReadOnlyTextField(
              colors: Colors.grey.shade500,
              text: 'NID: ' + user.nid,
              fontSize: 20.0,
            ),
            Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ReUseableFormInputField(
                    labelText: 'Username',
                    controller: _usernameController,
                  ),
                  ReUseableFormInputField(
                    labelText: 'First name',
                    controller: _firstnameController,
                  ),
                  ReUseableFormInputField(
                    labelText: 'Last name',
                    controller: _lastnameController,
                  ),
                  Column(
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
                        checkBoxCallback: (value) {
                          user.isActive = value;
                          print(user.isActive);
                        },
                      ),
                      ReUseableCheckboxTile(
                        role: user.isStaff,
                        roleName: 'Staff',
                        checkBoxCallback: (value) {
                          user.isActive = value;
                        },
                      ),
                      ReUseableCheckboxTile(
                        role: user.isGeneralUser,
                        roleName: 'General User',
                        checkBoxCallback: (value) {
                          user.isActive = value;
                        },
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  ReUseableRoundedButton(
                    buttonText: 'Update',
                    onPressed: () {},
                  )
                ],
              ),
            ),
          ],
        ),
      ),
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
