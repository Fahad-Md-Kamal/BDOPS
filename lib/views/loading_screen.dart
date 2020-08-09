import 'dart:io';

import 'package:bdopsApp/providers/userProvider.dart';
import 'package:bdopsApp/views/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class LoadingScreen extends StatefulWidget {
  static String viewName = 'LoadingScreen';

  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  BuildContext _context;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getThingsOnStartup().then(
      (value) => {
        _logout(),
      },
    );
  }

  Future _getThingsOnStartup() async {
    await Future.delayed(Duration(seconds: 1));
  }

  void _logout() {
    try {
      Provider.of<UserProvider>(_context, listen: false).logoutUser();
      Fluttertoast.showToast(
        msg: 'You are being Logged Out',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 2,
        backgroundColor: Colors.yellow.shade800,
        textColor: Colors.white,
        fontSize: 16.0,
      );
      Navigator.pop(context, LoginView.viewName);
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    _context = context;

    return Scaffold(
      body: Center(
          child: SpinKitDoubleBounce(
        color: Colors.teal,
        size: 100.0,
      )),
    );
  }
}
