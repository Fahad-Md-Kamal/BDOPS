import 'dart:async';

import 'package:bdopsApp/models/patientTracking.dart';
import 'package:bdopsApp/providers/patient_track_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/utils/mapUtility.dart';
import 'package:bdopsApp/views/patientTracker/patinet_list.dart';
import 'package:bdopsApp/views/userAssignments/task_form.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class PatientDetailView extends StatefulWidget {
  static String viewName = 'PatientDetailView';

  @override
  _PatientDetailViewState createState() => _PatientDetailViewState();
}

class _PatientDetailViewState extends State<PatientDetailView> {
  final Completer<GoogleMapController> _controller = Completer();
  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};
  MapType _currentMapType = MapType.normal;

  int _markerNumber = 0;

  void _onMapTypeToggle() {
    setState(
      () {
        _currentMapType =
            _currentMapType == MapType.normal ? MapType.hybrid : MapType.normal;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<PatientTrackerProvider>(context);
    var patientDetail = provider.getPatientDetail;
    setState(() {
      for (var area in patientDetail.warnedAreas!) {
        _markerNumber += 1;
        var latLang = LatLng(area.lat!, area.lng!);

        _markers.add(
          MapUtility().createWarnedAreaMarker(
            warnedAreas: area,
            patinetName: patientDetail.name,
            onTap: () {
              // showModalBottomSheet(
              //   context: context,
              //   builder: (BuildContext context) => AddTaskForm(),
              // );

              // BottomSheet();

              // showDialog(
              //   context: context,
              //   builder: (context) {
              //     return AlertDialog(
              //       title: Text('Choose Action'),
              //       actions: [
              //         RaisedButton.icon(
              //           color: Colors.red.shade800,
              //           label: Text(
              //             'Delete Patient',
              //           ),
              //           icon: Icon(
              //             FontAwesomeIcons.trashAlt,
              //           ),
              //           onPressed: () {
              //             Navigator.pop(context);
              //           },
              //         ),
              //         RaisedButton.icon(
              //           color: Colors.teal.shade800,
              //           label: Text('Update Patient'),
              //           icon: Icon(
              //             FontAwesomeIcons.edit,
              //           ),
              //           onPressed: () {
              //             Navigator.pop(context);
              //           },
              //         ),
              //       ],
              //     );
              //   },
              // );
            },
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
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Patient Detail'),
        centerTitle: true,
      ),
      body: Consumer<PatientTrackerProvider>(
        builder: (_, patinetTrackerProvider, __) {
          var patient = patinetTrackerProvider.getPatientDetail;
          return ListView(
            children: [
              ListTile(
                leading: Text("Name: ${patient.name}"),
                title: Text("${patient.postedOn}"),
                trailing: IconButton(
                  icon: Icon(FontAwesomeIcons.ellipsisV),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text('Choose Action'),
                          actions: [
                            RaisedButton.icon(
                              color: Colors.red.shade800,
                              label: Text(
                                'Delete Patient',
                              ),
                              icon: Icon(
                                FontAwesomeIcons.trashAlt,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                            RaisedButton.icon(
                              color: Colors.teal.shade800,
                              label: Text('Update Patient'),
                              icon: Icon(
                                FontAwesomeIcons.edit,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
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
                      height: 400,
                      padding: EdgeInsets.only(
                        bottom: 20.00,
                      ),
                      child: Stack(
                        children: [
                          GoogleMap(
                            onTap: (argument) {
                              if (patientDetail.warnedAreas!.length < 5) {
                                patinetTrackerProvider.createWarnedArea(
                                  patientId: patient.id,
                                  lat: argument.latitude,
                                  lng: argument.longitude,
                                );
                              } else {
                                Fluttertoast.showToast(
                                  msg: 'Cannot add any more markes',
                                  backgroundColor: Colors.red.shade600,
                                );
                              }
                            },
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
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // ReUseableRoundedButton(
                    //   buttonText: 'Submit',
                    //   onPressed: () {
                    //     for (var mark in _markers) {
                    //       patient.warnedAreas.add(
                    //         new WarnedAreas(
                    //           lat: mark.position.latitude,
                    //           lng: mark.position.longitude,
                    //         ),
                    //       );
                    //     }
                    //   },
                    // ),
                    ReUseableRoundedButton(
                      buttonColor: Colors.pink.shade700,
                      buttonText: 'Delete patient',
                      onPressed: () {
                        patinetTrackerProvider
                            .deletePatinet(patientId: patientDetail.id)
                            .then((value) {
                          if (value == true) {
                            Fluttertoast.showToast(
                              msg: patinetTrackerProvider.getMessage!,
                              backgroundColor: Colors.green.shade300,
                            );

                            Navigator.popAndPushNamed(
                              context,
                              PatientListView.viewName,
                            );
                          } else {
                            Fluttertoast.showToast(
                              msg: patinetTrackerProvider.getMessage!,
                              backgroundColor: Colors.red.shade300,
                            );
                          }
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
