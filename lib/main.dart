import 'dart:collection';

import 'package:bdopsApp/views/cluster_view.dart';
import 'package:bdopsApp/views/login.dart';
import 'package:bdopsApp/views/registration.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Bdops());
}

class Bdops extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: Colors.teal,
      ),
      initialRoute: ClusterView.viewName,
      routes: {
        ClusterView.viewName: (context) => ClusterView(),
        RegisterView.viewName: (context) => RegisterView(),
        LoginView.viewName: (context) => LoginView(),
      },
    );
  }
}
