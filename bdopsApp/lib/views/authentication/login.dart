import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/views/cluster_view.dart';
import 'package:bdopsApp/widgets/form_inputfield.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';

// ProgressDialog pr;

class LoginView extends StatefulWidget {
  static String viewName = 'LoginView';

  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  String? _email;
  String? _password;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    // pr = ProgressDialog(
    //   context,
    // );
    // pr.style(message: 'Fetching User data');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
          'LOG IN',
          style: xAppBardTitle,
        ),
      ),
      drawer: AppSideNav(),
      body: Consumer<AuthProvider>(
        builder: (context, providerData, _) => Container(
          padding: EdgeInsets.symmetric(
            horizontal: 24.0,
            vertical: 50.0,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(
                    FontAwesomeIcons.userSecret,
                    size: 100.0,
                    color: Colors.teal.shade600,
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
                      _email = value;
                    },
                  ),
                  ReUseableFormInputField(
                    labelText: 'Password',
                    validators: (value) {
                      _password = value;
                      if (value.isEmpty) {
                        return 'Password is Required';
                      }
                    },
                    onSaved: (value) {
                      _password = value;
                    },
                    obsecureText: true,
                  ),
                  SizedBox(
                    height: 20.0,
                  ),
                  ReUseableRoundedButton(
                    buttonText: 'Login',
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      _formKey.currentState!.save();
                      // await pr.show();
                      await providerData.loginUser(_email, _password).then(
                            (value) => {
                              value
                                  ? {
                                      _formKey.currentState!.reset(),
                                      Fluttertoast.showToast(
                                          msg: 'Logged In Successfully',
                                          toastLength: Toast.LENGTH_SHORT,
                                          gravity: ToastGravity.BOTTOM,
                                          timeInSecForIosWeb: 2,
                                          backgroundColor:
                                              Colors.green.shade700,
                                          textColor: Colors.white,
                                          fontSize: 16.0),
                                      Navigator.of(context)
                                          .pushNamedAndRemoveUntil(
                                        ClusterView.viewName,
                                        (route) => false,
                                      )
                                    }
                                  : {
                                      // pr.hide(),
                                      Fluttertoast.showToast(
                                          msg: providerData.getMessage!,
                                          toastLength: Toast.LENGTH_SHORT,
                                          gravity: ToastGravity.BOTTOM,
                                          timeInSecForIosWeb: 2,
                                          backgroundColor: Colors.red.shade300,
                                          textColor: Colors.white,
                                          fontSize: 16.0),
                                    },
                            },
                          );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
