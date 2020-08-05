import 'package:bdopsApp/widgets/form_inputfield.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:bdopsApp/widgets/sidenav.dart';
import 'package:flutter/material.dart';

class RegisterView extends StatefulWidget {
  static String viewName = 'RegisterView';

  @override
  _RegisterViewState createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  String _email;
  String _password;
  String _vpassword;
  String _nid;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppSideNav(),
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
      body: Container(
        margin: EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                  labelText: 'NID Number',
                  validators: (value) {
                    if (value.isEmpty) {
                      return 'NID Number is Required';
                    }
                  },
                  onSaved: (value) {
                    _nid = value;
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
                ReUseableFormInputField(
                  labelText: 'Verify Password',
                  validators: (value) {
                    if (value.isEmpty) {
                      return 'Verification Password is Required';
                    }
                    if (_vpassword != _password) {
                      return 'Both password verification faild';
                    }
                  },
                  onSaved: (newValue) => {_vpassword = newValue},
                  obsecureText: true,
                ),
                SizedBox(
                  height: 10.0,
                ),
                ReUseableRoundedButton(
                  buttonText: 'SIGN UP',
                  onPressed: () {
                    if (!_formKey.currentState.validate()) {
                      return;
                    }

                    _formKey.currentState.save();
                    print(_email);
                    print(_nid);
                    print('pass $_password');
                    print('vpass :$_vpassword');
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

// Widget _buildEmail() {
//   return TextFormField(
//     decoration: InputDecoration(labelText: 'Email'),
//     validator: (value) {
//       if (value.isEmpty) {
//         return 'Email is Required';
//       }
//       if (!RegExp(
//               r"[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?")
//           .hasMatch(value)) {
//         return 'Please enter a valid email Address';
//       }
//     },
//     onSaved: (value) {
//       _email = value;
//     },
//   );
// }

// Widget _buildnid() {
//   return TextFormField(
//     decoration: InputDecoration(labelText: 'NID Number'),
//     validator: (value) {
//       if (value.isEmpty) {
//         return 'NID Number is Required';
//       }
//     },
//     onSaved: (value) {
//       _nid = value;
//     },
//   );
// }

// Widget _buildPassword() {
//   return TextFormField(
//     decoration: InputDecoration(labelText: 'Password'),
//     obscureText: true,
//     validator: (value) {
//       if (value.isEmpty) {
//         return 'Password is Required';
//       }
//     },
//     onSaved: (value) {
//       _password = value;
//     },
//   );
// }

// Widget _buildVerifyPassword() {
//   return TextFormField(
//     decoration: InputDecoration(labelText: 'Verification Password'),
//     obscureText: true,
//     validator: (value) {
//       if (value.isEmpty) {
//         return 'Verification Password is Required';
//       }
//       if (_vpassword != _password) {
//         return 'Both password verification faild';
//       }
//     },
//     onSaved: (newValue) => {_vpassword = newValue},
//   );
// }
