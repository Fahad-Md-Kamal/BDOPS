import 'package:app/views/cluster_view.dart';
import 'package:app/views/login_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(BdopsApp());
}

class BdopsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.teal,
      ),
      initialRoute: ClusterView.routeName,
      routes: {
        ClusterView.routeName: (context) => ClusterView(),
        LoginView.routeName: (context) => LoginView(),
      },
    );
  }
}
