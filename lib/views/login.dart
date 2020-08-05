import 'package:bdopsApp/widgets/form_inputfield.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:bdopsApp/widgets/sidenav.dart';
import 'package:flutter/material.dart';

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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
          'Log In',
          style: TextStyle(
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      drawer: AppSideNav(),
      body: Container(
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
                  buttonText: 'LOG IN',
                  onPressed: () {
                    if (!_formKey.currentState.validate()) {
                      return;
                    }

                    _formKey.currentState.save();
                    print(_email);
                    print('pass $_password');
                    _formKey.currentState.reset();
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
