import 'dart:async';

import 'package:bdopsApp/providers/casesProvider.dart';
import 'package:bdopsApp/providers/patient_track_provider.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/utils/mapUtility.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class ClusterView extends StatefulWidget {
  static const viewName = 'ClusterView';
  @override
  _ClusterViewState createState() => _ClusterViewState();
}

enum ShowingMap { Cases, WarnedAreas }

class _ClusterViewState extends State<ClusterView> {
  Completer<GoogleMapController> _controller = Completer();
  MapType _currentMapType = MapType.hybrid;

  /// Whether to show alert areas of identified areas.
  ShowingMap _showingMap = ShowingMap.Cases;

  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};

  final Set<Marker> _warnedMarkers = {};
  final Set<Circle> _warnedCircles = {};

  void _onMapTypeToggle() {
    setState(
      () {
        _currentMapType =
            _currentMapType == MapType.normal ? MapType.hybrid : MapType.normal;
      },
    );
  }

  void _onShowingMapToggle() {
    setState(
      () {
        _showingMap = _showingMap == ShowingMap.Cases
            ? ShowingMap.WarnedAreas
            : ShowingMap.Cases;
      },
    );
  }

  @override
  void initState() {
    Future.microtask(() => context.read<CasesProvider>().emptydata());
    Future.microtask(() => context.read<PatientTrackerProvider>().emptydata());

    Future.microtask(() => context.read<CasesProvider>().fetchCasesForCluster(
          isSolved: false,
          isApproved: true,
        ));
    Future.microtask(
      () => context.read<PatientTrackerProvider>().fetchWarnedAreaList(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var casesList = Provider.of<CasesProvider>(context).getClasterCasesList;

    for (var caseItem in casesList) {
      var latLang = LatLng(caseItem.lat!, caseItem.lng!);
      _markers.add(
        MapUtility().createMarker(caseItem: caseItem),
      );
      _circles.add(
        MapUtility().createCircle(
          circleId: caseItem.id.toString(),
          latLng: latLang,
          circleColor: Color.fromRGBO(255, 0, 0, -80),
        ),
      );
    }

    var warnedAreasList =
        Provider.of<PatientTrackerProvider>(context).getWarnedAreaList;

    for (var item in warnedAreasList) {
      var latLang = LatLng(item.lat!, item.lng!);
      // _warnedMarkers.add(
      //   MapUtility().createWarnedAreaMarker(
      //     warnedAreas: item,
      //   ),
      // );
      _warnedCircles.add(
        MapUtility().createCircle(
          circleId: item.id.toString(),
          latLng: latLang,
          circleColor: Colors.yellow.withOpacity(.3),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: Column(
          children: [
            Text(
              'B-DOPS',
              style: TextStyle(
                fontSize: 25.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              _showingMap == ShowingMap.Cases
                  ? 'Detected Dengue Cases'
                  : 'Identified Patient\'s visited Areas',
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      drawer: AppSideNav(),
      body: Stack(
        children: [
          GoogleMap(
            myLocationEnabled: true,
            mapType: _currentMapType,
            initialCameraPosition: MapUtility.initialPosition,
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
            markers:
                _showingMap == ShowingMap.Cases ? _markers : _warnedMarkers,
            circles:
                _showingMap == ShowingMap.Cases ? _circles : _warnedCircles,
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.topRight,
              child: Column(
                children: [
                  FloatingActionButton(
                    heroTag: 'btn1',
                    backgroundColor: Colors.orange.shade400,
                    child: Icon(Icons.layers, size: 40.00),
                    onPressed: _onMapTypeToggle,
                  ),
                  SizedBox(height: 100.0),
                  FloatingActionButton(
                    heroTag: 'btn2',
                    backgroundColor: Colors.purple.shade400,
                    child: Icon(Icons.warning, size: 35.00),
                    onPressed: _onShowingMapToggle,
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
