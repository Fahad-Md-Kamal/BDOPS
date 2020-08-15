import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/views/cluster_view.dart';
import 'package:bdopsApp/widgets/form_inputfield.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:bdopsApp/widgets/sidenav.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';

ProgressDialog pr;

class RegisterView extends StatefulWidget {
  static String viewName = 'RegisterView';

  @override
  _RegisterViewState createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  User user = User();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    pr = ProgressDialog(context);
    pr.style(message: 'Fetching User data');

    return Scaffold(
      // drawer: AppSideNav(),
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
          'User Registration',
          style: TextStyle(
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Consumer<AuthProvider>(
        builder: (context, providerData, _) => Container(
          margin: EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    Icons.account_box,
                    size: 150.0,
                    color: Colors.teal.shade600,
                  ),
                  SizedBox(
                    height: 10.0,
                  ),
                  ReUseableFormInputField(
                    labelText: 'Email',
                    validators: (value) {
                      if (value.isEmpty) {
                        return 'Email is Required';
                      }
                      if (!RegExp(
                              r"[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?")
                          .hasMatch(value)) {
                        return 'Please enter a valid email Address';
                      }
                    },
                    onSaved: (value) {
                      user.email = value.trim();
                    },
                  ),
                  ReUseableFormInputField(
                    labelText: 'NID Number',
                    validators: (value) {
                      if (value.isEmpty) {
                        return 'NID Number is Required';
                      }
                      if (value.length < 13) {
                        user.nid = value.trim();
                        return '13 characters min-lenght but ${user.nid.length} were provided';
                      }
                    },
                    onSaved: (value) => {user.nid = value.trim()},
                  ),
                  ReUseableFormInputField(
                    labelText: 'Password',
                    obsecureText: true,
                    validators: (value) {
                      if (value.isEmpty) {
                        return 'Password is Required';
                      }
                      user.password = value;
                    },
                    onSaved: (value) => {user.password = value.trim()},
                  ),
                  ReUseableFormInputField(
                    labelText: 'Verify Password',
                    obsecureText: true,
                    validators: (value) {
                      if (value.isEmpty) {
                        return 'Verification Password is Required';
                      }
                      if (value != user.password) {
                        return 'Both password verification faild';
                      }
                    },
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  ReUseableRoundedButton(
                    buttonText: 'SIGN UP',
                    onPressed: () async {
                      if (!_formKey.currentState.validate()) {
                        return;
                      }
                      _formKey.currentState.save();
                      await pr.show();
                      var resp = await providerData.registerUser(user);
                      if (resp == true) {
                        _formKey.currentState.reset();
                        Navigator.pushReplacementNamed(
                            context, ClusterView.viewName);

                        Fluttertoast.showToast(
                          msg: 'Please wait for approval',
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 2,
                          backgroundColor: Colors.green.shade700,
                          textColor: Colors.white,
                          fontSize: 16.0,
                        );
                      } else {
                        Fluttertoast.showToast(
                          msg: providerData.getMessage,
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 2,
                          backgroundColor: Colors.red.shade300,
                          textColor: Colors.white,
                          fontSize: 16.0,
                        );
                      }
                      pr.hide();
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
