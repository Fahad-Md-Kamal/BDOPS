import 'dart:async';
import 'package:bdopsApp/models/patientTracking.dart';
import 'package:bdopsApp/providers/patient_track_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/utils/mapUtility.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:datetime_picker_formfield/datetime_picker_formfield.dart';
import 'package:provider/provider.dart';

String _patientName;
DateTime _patientDoB;

class PatientFormView extends StatefulWidget {
  static String viewName = 'PatientFormView';

  @override
  _PatientFormViewState createState() => _PatientFormViewState();
}

class _PatientFormViewState extends State<PatientFormView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final format = DateFormat("yyyy-MM-dd");

  Completer<GoogleMapController> _controller = Completer();
  final Set<Marker> _markers = {};
  final Set<Circle> _circles = {};
  MapType _currentMapType = MapType.normal;
  int _markerNumber = 5;

  void _onMapTypeToggle() {
    setState(
      () {
        _currentMapType =
            _currentMapType == MapType.normal ? MapType.hybrid : MapType.normal;
      },
    );
  }

  void _removeMarker(latLang) {
    setState(() {
      Marker marker =
          _markers.firstWhere((marker) => marker.position == latLang);
      _markers.remove(marker);
    });
  }

  void _addMarker(LatLng latLng) {
    if (_markerNumber > 0) {
      _markers.add(
        Marker(
          markerId: MarkerId('${_markerNumber -= 1}'),
          position: latLng,
          onTap: () {
            _removeMarker(latLng);
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Patient Information Form'),
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
          child: Consumer<PatientTrackerProvider>(
            builder: (_, providerData, __) {
              return ListView(
                children: [
                  TextField(
                    autofocus: true,
                    decoration: InputDecoration(
                      labelText: '* Patient Name:',
                    ),
                    onChanged: (value) {
                      _patientName = value;
                    },
                  ),
                  DateTimeField(
                    format: format,
                    decoration: InputDecoration(
                      labelText: '* DoB:',
                    ),
                    onShowPicker: (context, currentValue) {
                      return showDatePicker(
                          context: context,
                          firstDate: DateTime(1900),
                          initialDate: currentValue ?? DateTime.now(),
                          lastDate: DateTime(2050));
                    },
                    onChanged: (value) {
                      _patientDoB = value;
                    },
                  ),
                  SizedBox(height: 20.0),
                  ReUseableRoundedButton(
                    buttonText: 'Submit',
                    onPressed: () async {
                      if (_patientName == '') {
                        Fluttertoast.showToast(
                          msg: 'Patient Name Required',
                          backgroundColor: Colors.red.shade800,
                        );
                        return;
                      }
                      if (_patientDoB == null) {
                        Fluttertoast.showToast(
                          msg: 'Patient Date of Birth is Required',
                          backgroundColor: Colors.red.shade800,
                        );
                        return;
                      }
                      providerData.createPatientData(
                        patientName: _patientName,
                        patientDoB: _patientDoB,
                      );

                      // providerData
                      //     .createPatientData(patientInfo: _patientInfo)
                      //     .then(
                      //       (value) => {
                      //         if (value == true)
                      //           {
                      //             Fluttertoast.showToast(
                      //               msg: 'Successfully created',
                      //               toastLength: Toast.LENGTH_SHORT,
                      //               gravity: ToastGravity.BOTTOM,
                      //               timeInSecForIosWeb: 2,
                      //               backgroundColor: Colors.green.shade700,
                      //               textColor: Colors.white,
                      //               fontSize: 16.0,
                      //             ),
                      //           },
                      //       },
                      //     );
                    },
                  ),
                  if (providerData.getPatientDetail == null)
                    Text(
                      'Recently Visited Places',
                      style:
                          xAppBardTitle.copyWith(color: Colors.teal.shade800),
                    ),
                  if (providerData.getPatientDetail == null)
                    Divider(thickness: 5.0, color: Colors.yellow.shade900),
                  if (providerData.getPatientDetail == null)
                    Container(
                      height: 300,
                      padding: EdgeInsets.only(
                        bottom: 20.00,
                      ),
                      child: Stack(
                        children: [
                          GoogleMap(
                            onTap: (argument) {
                              setState(() {
                                _addMarker(argument);
                              });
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
                  if (providerData.getPatientDetail == null)
                    Divider(thickness: 5.0, color: Colors.yellow.shade900),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
