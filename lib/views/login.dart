import 'package:bdopsApp/providers/userProvider.dart';
import 'package:bdopsApp/views/cluster_view.dart';
import 'package:bdopsApp/widgets/form_inputfield.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:bdopsApp/widgets/sidenav.dart';
import 'package:flutter/material.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';

ProgressDialog pr;

class LoginView extends StatefulWidget {
  static String viewName = 'LoginView';

  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  String _email;
  String _password;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    pr = ProgressDialog(
      context,
    );
    pr.style(message: 'Fetching User data');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
          'LOG IN',
          style: TextStyle(
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      drawer: AppSideNav(),
      body: Consumer<UserProvider>(
        builder: (context, providerData, _) => Container(
          alignment: Alignment.center,
          margin: EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image(
                    image: AssetImage('images/mosquito-stop.png'),
                    height: 100.0,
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
                    height: 10.0,
                  ),
                  ReUseableRoundedButton(
                    buttonText: 'Login',
                    onPressed: () async {
                      if (!_formKey.currentState.validate()) {
                        return;
                      }
                      _formKey.currentState.save();
                      await pr.show();
                      Provider.of<UserProvider>(context, listen: false)
                          .fetchUser(_email, _password)
                          .then(
                            (value) => {
                              value
                                  ? {
                                      _formKey.currentState.reset(),
                                      Fluttertoast.showToast(
                                          msg: 'Logged In Successfully',
                                          toastLength: Toast.LENGTH_SHORT,
                                          gravity: ToastGravity.BOTTOM,
                                          timeInSecForIosWeb: 2,
                                          backgroundColor:
                                              Colors.green.shade700,
                                          textColor: Colors.white,
                                          fontSize: 16.0),
                                      Navigator.pushReplacementNamed(
                                          context, ClusterView.viewName),
                                    }
                                  : {
                                      pr.hide(),
                                      Fluttertoast.showToast(
                                          msg: providerData.errorMessage,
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
