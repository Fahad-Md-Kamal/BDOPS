import 'dart:async';

import 'package:bdopsApp/shared/sidenav.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

String img =
    'https://encrypted-tbn0.gstatic.com/images?q=tbn%3AANd9GcS_rbrCDbss3kRmbeiZoslsXiTdENOYg9iXCA&usqp=CAU';

class ClusterView extends StatefulWidget {
  static const viewName = 'ClusterView';
  @override
  _ClusterViewState createState() => _ClusterViewState();
}

class _ClusterViewState extends State<ClusterView> {
  Completer<GoogleMapController> _controller = Completer();
  MapType _currentMapType = MapType.normal;
  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};

  static final CameraPosition _initialPosition = CameraPosition(
    target: LatLng(23.6493249, 90.4830689),
    zoom: 13.0,
  );

  void _onMapTypeToggle() {
    setState(() {
      _currentMapType =
          _currentMapType == MapType.normal ? MapType.hybrid : MapType.normal;
    });
  }

  void _createMarker(LatLng latLng) {
    setState(() {
      _markers.add(
        Marker(
          markerId: MarkerId('bigTech Corp.'),
          position: LatLng(latLng.latitude, latLng.longitude),
          infoWindow: InfoWindow(
            title: 'Fahad',
            snippet: 'Home Sweet Home',
          ),
        ),
      );
    });
    _createCircle(latLng);
  }

  void _createCircle(LatLng latLng) {
    setState(() {
      _circles.add(
        Circle(
          circleId: CircleId('value'),
          center: LatLng(latLng.latitude, latLng.longitude),
          fillColor: Color.fromRGBO(255, 0, 0, -80),
          radius: 1000,
          strokeWidth: 0,
        ),
      );
    });
  }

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
      drawer: AppSideNav(),
      body: ListView(
        physics: NeverScrollableScrollPhysics(),
        children: [
          Container(
            height: 400.0,
            child: mapView(),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Align(
              alignment: Alignment.topRight,
              child: Column(
                children: [
                  FloatingActionButton(
                    heroTag: 'btn1',
                    backgroundColor: Colors.orange.shade500,
                    child: Icon(Icons.map, size: 40.00),
                    onPressed: _onMapTypeToggle,
                  ),
                  SizedBox(height: 10.0),
                  FloatingActionButton(
                    heroTag: 'btn2',
                    backgroundColor: Colors.orange.shade500,
                    child: Icon(Icons.add_location, size: 40.00),
                    onPressed: _onMapTypeToggle,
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

  GoogleMap mapView() {
    return GoogleMap(
      myLocationEnabled: true,
      onTap: (argument) {
        _createMarker(argument);
      },
      mapType: _currentMapType,
      initialCameraPosition: _initialPosition,
      onMapCreated: (GoogleMapController controller) {
        _controller.complete(controller);
      },
      markers: _markers,
      circles: _circles,
      // gestureRecognizers: Set()
      //   ..add(
      //     Factory<EagerGestureRecognizer>(() => EagerGestureRecognizer()),
      //   ),
    );
  }
}
