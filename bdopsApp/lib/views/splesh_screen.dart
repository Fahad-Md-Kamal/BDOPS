import 'dart:async';

import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/views/cluster_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BdopsSplashView extends StatefulWidget {
  static const viewName = 'BdopsSplashView';
  @override
  _BdopsSplashViewState createState() => _BdopsSplashViewState();
}

class _BdopsSplashViewState extends State<BdopsSplashView> {
  @override
  void initState() {
    super.initState();
    Timer(
      Duration(seconds: 3),
      () {
        _getUser();
      },
    );
  }

  void _getUser() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if (sharedPreferences.getString('refreshToken') != null &&
        !JwtDecoder.isExpired(sharedPreferences.getString('refreshToken')!)) {
      await Provider.of<AuthProvider>(
        context,
        listen: false,
      ).getLoggedinUserData();
    }

    Navigator.pushReplacementNamed(context, ClusterView.viewName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
          child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [
              0.2,
              0.6,
              0.9,
            ],
            colors: [
              Colors.teal.shade50,
              Colors.teal.shade200,
              Colors.teal.shade400,
            ],
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 50.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome \n To',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 40.0,
                fontWeight: FontWeight.w900,
                color: Colors.teal.shade800,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Bangladesh Dengue Outbreak Prevention Surveillance System ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30.0,
                fontWeight: FontWeight.w900,
                color: Colors.grey.shade800,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'BDOPS',
              style: TextStyle(
                fontSize: 60.0,
                fontWeight: FontWeight.w900,
                color: Colors.teal.shade900,
              ),
            ),
            SizedBox(height: 50),
            SpinKitCircle(
              size: 80.0,
              color: Colors.yellow.shade200,
            )
          ],
        ),
      )),
    );
  }
}
