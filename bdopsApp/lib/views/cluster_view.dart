import 'dart:async';

import 'package:bdopsApp/providers/casesProvider.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/utils/mapUtility.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class ClusterView extends StatefulWidget {
  static const viewName = 'ClusterView';
  @override
  _ClusterViewState createState() => _ClusterViewState();
}

class _ClusterViewState extends State<ClusterView> {
  Completer<GoogleMapController> _controller = Completer();
  MapType _currentMapType = MapType.hybrid;
  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};

  void _onMapTypeToggle() {
    setState(
      () {
        _currentMapType =
            _currentMapType == MapType.normal ? MapType.hybrid : MapType.normal;
      },
    );
  }

  @override
  void initState() {
    Future.microtask(() => context.read<CasesProvider>().emptydata());
    Future.microtask(() => context.read<CasesProvider>().fetchCasesForCluster(
          isSolved: false,
          isApproved: true,
        ));
    // _createMarker(MapUtility.initialPosition.target);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var casesList = Provider.of<CasesProvider>(context).getClasterCasesList;
    for (var caseItem in casesList) {
      var latLang = LatLng(caseItem.lat, caseItem.lng);
      _markers.add(
        MapUtility().createMarker(caseItem: caseItem
            // latLng: latLang,
            // markerId: caseItem.id.toString(),
            ),
      );
      _circles.add(
        MapUtility().createCircle(
          circleId: caseItem.id.toString(),
          latLng: latLang,
          circleColor: Color.fromRGBO(255, 0, 0, -80),
        ),
      );
    }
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
      drawer: AppSideNav(),
      body: Stack(
        children: [
          GoogleMap(
            myLocationEnabled: true,
            // onTap: (argument) {
            //   _createMarker(argument);
            // },
            mapType: _currentMapType,
            initialCameraPosition: MapUtility.initialPosition,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
            markers: _markers,
            circles: _circles,
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.topRight,
              child: Column(
                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FloatingActionButton(
                    heroTag: 'btn1',
                    backgroundColor: Colors.orange.shade500,
                    child: Icon(Icons.layers, size: 40.00),
                    onPressed: _onMapTypeToggle,
                  ),
                  SizedBox(height: 100.0),

                  /// TODO: Switch to see warned areas.
                  FloatingActionButton(
                    heroTag: 'btn2',
                    backgroundColor: Colors.purple.shade900,
                    child: Icon(Icons.warning, size: 40.00),
                    onPressed: () {
                      Fluttertoast.showToast(
                        msg: 'Please Implement to see the warned areas.',
                        backgroundColor: Colors.redAccent,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.00),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Text(
                'B-DOPS \u00a9Fahad Md Kamal',
                style: _currentMapType == MapType.normal
                    ? TextStyle(
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w900,
                      )
                    : TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
