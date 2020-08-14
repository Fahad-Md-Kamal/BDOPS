import 'package:app/shared/side_nav_drawer.dart.dart';
import 'package:flutter/material.dart';

class ClusterView extends StatefulWidget {
  static const routeName = 'ClusterView';

  @override
  _ClusterViewState createState() => _ClusterViewState();
}

class _ClusterViewState extends State<ClusterView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('B-DOPS'),
        centerTitle: true,
      ),
      drawer: SideNavDrawer(),
    );
  }
}
