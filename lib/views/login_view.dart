import 'package:app/models/authData.dart';
import 'package:app/models/user.dart';
import 'package:app/services/api_request.dart';
import 'package:app/shared/side_nav_drawer.dart.dart';
import 'package:app/utils/text_decorations.dart';
import 'package:app/widgets/form_input_field.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart';
import 'package:jwt_decode_token/jwt_decode_token.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

ProgressDialog pr;

class LoginView extends StatefulWidget {
  static String routeName = 'LoginView';

  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
  String _email;
  String _password;

  void _loginUser(email, password) async {
    await pr.show();
    var response = await ApiRequest().loginUser(
      email: email,
      password: password,
    );
    pr.hide();
    if (response.statusCode == 200) {
      _authTokenHandeler(response);
      Fluttertoast.showToast(
          msg: 'Logged In Successfully',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 2,
          backgroundColor: Colors.green.shade700,
          textColor: Colors.white,
          fontSize: 16.0);
    } else {
      Fluttertoast.showToast(
          msg: 'Faield to Log in',
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.BOTTOM,
          timeInSecForIosWeb: 2,
          backgroundColor: Colors.red.shade700,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }

  void _authTokenHandeler(Response response) {
    var tokens = authTokensFromJson(response.body);
    _getLoginUser(decodeJwt(tokens.access)['user_id']);
  }

  void _getLoginUser(userId) async {
    var resp = await ApiRequest().getAUser(userId: userId);
    if (resp.statusCode == 200) {
      _saveLoginUserData(userFromJson(resp.body));
    }
  }

  void _saveLoginUserData(User user) async {
    final SharedPreferences prefs = await _prefs;
    prefs.setInt('userId', user.id);
    prefs.setString('email', user.email);
    prefs.setString('nid', user.nid);
    prefs.setString('username', user.username);
    prefs.setString('firstName', user.firstName);
    prefs.setString('lastName', user.lastName);
    prefs.setString('image', user.image);
    prefs.setBool('isAuthority', user.isAuthority);
    prefs.setBool('isGeneralUser', user.isGeneralUser);
    prefs.setBool('loggedIn', true);
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    pr = ProgressDialog(context);
    pr.style(message: 'Loggin in user');

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
          'LOG IN',
          style: xAppBardTitle,
        ),
      ),
      drawer: SideNavDrawer(),
      body: Container(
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
                Material(
                  elevation: 5.0,
                  color: Colors.yellow.shade800,
                  borderRadius: BorderRadius.circular(30.0),
                  child: MaterialButton(
                    child: Text(
                      'SUBMIT',
                      style: xButtonText,
                    ),
                    onPressed: () {
                      _formKey.currentState.validate();
                      _formKey.currentState.save();
                      _loginUser(_email, _password);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
