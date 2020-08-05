import 'package:bdopsApp/widgets/sidenav.dart';
import 'package:flutter/material.dart';

String img =
    'https://encrypted-tbn0.gstatic.com/images?q=tbn%3AANd9GcS_rbrCDbss3kRmbeiZoslsXiTdENOYg9iXCA&usqp=CAU';

class ClusterView extends StatefulWidget {
  static const viewName = 'ClusterView';
  @override
  _ClusterViewState createState() => _ClusterViewState();
}

class _ClusterViewState extends State<ClusterView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Text(
          'B-DOPS',
          style: TextStyle(
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Card(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // CLUSTER LABEL
              Container(
                margin: EdgeInsets.only(bottom: 10.0),
                decoration: BoxDecoration(
                    // color: Colors.deepPurple,
                    // borderRadius: BorderRadius.circular(12.0),
                    ),
                padding: EdgeInsets.symmetric(vertical: 10.0),
                child: Center(
                  child: Text(
                    'CLUSTER MAP',
                    style: TextStyle(
                      color: Colors.teal,
                      fontSize: 30.0,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              // MAP IMAGE
              Image.network(
                img,
                fit: BoxFit.fill,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // RED ZONE message area.
                  ZoneWarningCard(
                    zoneColor: Colors.red.shade700,
                    headingText: 'RED ZONE',
                    zoneMessage:
                        'Red zone area\'s residences are requested to take extra precautions since there is a big chance of and outbreak.',
                  ),
                  // GREEN ZONE message area.
                  ZoneWarningCard(
                    zoneColor: Colors.yellow.shade800,
                    headingText: 'Yellow Zone',
                    zoneMessage:
                        'We have some dengue cases that is related with this zone(s). Residences of this zone(s) are requested to be causious till further update.',
                  )
                ],
              )
            ],
          ),
        ),
      ),
      drawer: AppSideNav(),
    );
  }
}

class ZoneWarningCard extends StatelessWidget {
  final Color zoneColor;
  final String headingText;
  final String zoneMessage;

  ZoneWarningCard({
    @required this.zoneColor,
    @required this.headingText,
    @required this.zoneMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.0),
      padding: EdgeInsets.symmetric(
        horizontal: 10.0,
        vertical: 20.0,
      ),
      color: zoneColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            headingText,
            style: TextStyle(
              color: Colors.white,
              fontSize: 25.0,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 20.0),
          Text(
            zoneMessage,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 22.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
