import 'dart:async';

import 'package:bdopsApp/providers/patient_track_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/utils/mapUtility.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class PatientDetailView extends StatefulWidget {
  static String viewName = 'PatientDetailView';

  @override
  _PatientDetailViewState createState() => _PatientDetailViewState();
}

class _PatientDetailViewState extends State<PatientDetailView> {
  Completer<GoogleMapController> _controller = Completer();
  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};
  MapType _currentMapType = MapType.normal;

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
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var patientDetail =
        Provider.of<PatientTrackerProvider>(context).getPatientDetail;
    for (var area in patientDetail.warnedAreas) {
      var latLang = LatLng(area.lat, area.lng);
      _markers.add(
        MapUtility().createMarker(
          latLng: latLang,
          markerId: patientDetail.id.toString(),
        ),
      );
      _circles.add(
        MapUtility().createCircle(
          circleId: patientDetail.id.toString(),
          latLng: latLang,
          circleColor: Color.fromRGBO(224, 188, 67, 50),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Patient Detail'),
        centerTitle: true,
      ),
      body: Consumer<PatientTrackerProvider>(
        builder: (_, patinetTrackerProvider, __) {
          return ListView(
            children: [
              ListTile(
                leading: Text(
                    "Name: ${patinetTrackerProvider.getPatientDetail.name}"),
                title: Text(
                    "${patinetTrackerProvider.getPatientDetail.dateOfBirth}"),
                trailing: IconButton(
                  icon: Icon(FontAwesomeIcons.ellipsisV),
                  onPressed: () {},
                ),
              ),
              SizedBox(height: 20.0),
              Center(
                child: Text(
                  'Recently Visited Area(s)',
                  style: xAppBardTitle.copyWith(color: Colors.yellow.shade900),
                ),
              ),
              SizedBox(height: 20.0),
              Container(
                width: 600.0,
                height: 400.0,
                child: ListView(
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    Container(
                      height: 600,
                      padding: EdgeInsets.only(
                        bottom: 20.00,
                      ),
                      child: Stack(
                        children: [
                          GoogleMap(
                            // onTap: (argument) {
                            //   setState(() {
                            //     _latitude = argument.latitude;
                            //     _longitude = argument.longitude;
                            //     _markers.add(
                            //       Marker(
                            //         draggable: true,
                            //         markerId: MarkerId('NewLocation'),
                            //         position: argument,
                            //       ),
                            //     );
                            //   });
                            // },
                            mapType: _currentMapType,
                            initialCameraPosition: MapUtility.initialPosition,
                            onMapCreated: (GoogleMapController controller) {
                              _controller.complete(controller);
                            },
                            markers: _markers,
                            circles: _circles,
                            gestureRecognizers: {
                              Factory<OneSequenceGestureRecognizer>(
                                () => EagerGestureRecognizer(),
                              ),
                            },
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
                    ),
                  ],
                ),
              )
            ],
          );
        },
      ),
    );
  }
}
