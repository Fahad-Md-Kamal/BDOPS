import 'dart:async';
import 'dart:io';

import 'package:bdopsApp/models/CasesModels.dart';
import 'package:bdopsApp/providers/casesProvider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/utils/mapUtility.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class CaseSubmitFormView extends StatefulWidget {
  static const String viewName = "CaseSubmitFormView";

  @override
  _CaseSubmitFormViewState createState() => _CaseSubmitFormViewState();
}

class _CaseSubmitFormViewState extends State<CaseSubmitFormView> {
  Completer<GoogleMapController> _controller = Completer();
  MapType _currentMapType = MapType.normal;
  final Set<Marker> _markers = {};

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final picker = ImagePicker();

  File? _image;

  double? _latitude;
  double? _longitude;

  Future _getImage() async {
    try {
      Provider.of<CasesProvider>(context, listen: false).removeCheckedImage();
      final pickedFile = await picker.getImage(source: ImageSource.gallery);
      setState(() {
        _image = File(pickedFile!.path);
      });
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'No Picture was Selected !',
        backgroundColor: Colors.yellow.shade900,
      );
    }
  }

  void _onMapTypeToggle() {
    setState(
      () {
        _currentMapType =
            _currentMapType == MapType.normal ? MapType.hybrid : MapType.normal;
      },
    );
  }

  void _onSubmit() {
    var casesProvider = Provider.of<CasesProvider>(context, listen: false);
    CaseDetail newCase = CaseDetail();
    newCase.checkedImage = casesProvider.getCheckedImageResult;
    newCase.lat = _latitude;
    newCase.lng = _longitude;
    casesProvider
        .createNewCase(
          caseDetail: newCase,
        )
        .then((value) => value == true
            ? {
                casesProvider.removeCheckedImage(),
                Fluttertoast.showToast(
                  msg: 'Case Submitted for authortiy review',
                  backgroundColor: Colors.green.shade900,
                ),
                Navigator.pop(context),
              }
            : {
                Fluttertoast.showToast(
                  msg: 'Sorry..!! Could not Post the Case',
                  backgroundColor: Colors.red.shade900,
                )
              });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Consumer<CasesProvider>(
          builder: (_, casesProvider, __) {
            return Form(
              key: _formKey,
              child: ListView(
                children: [
                  SizedBox(height: 10.0),
                  if (_image == null)
                    Container(
                      alignment: Alignment.center,
                      child: Icon(Icons.image,
                          size: 100, color: Colors.grey.shade300),
                    )
                  else if (casesProvider.getCheckedImageResult != null)
                    Center(
                      child: Image(
                        image: NetworkImage(
                          casesProvider.getCheckedImageResult!.image!,
                        ),
                      ),
                    )
                  else
                    Center(
                      child: Image(
                        image: FileImage(_image!),
                      ),
                    ),
                  SizedBox(height: 10.0),
                  if (_image == null)
                    RaisedButton.icon(
                      onPressed: _getImage,
                      icon: Icon(
                        Icons.image,
                        color: Colors.white,
                      ),
                      label: Text(
                        'Upload Image To Check',
                        style: xAppBardTitle.copyWith(
                          color: Colors.white,
                          fontSize: 18.0,
                        ),
                      ),
                      color: Colors.teal.shade600,
                    )
                  else if (casesProvider.getCheckedImageResult == null)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RaisedButton(
                          color: Colors.yellow.shade900,
                          onPressed: () {
                            setState(() {
                              _image = null;
                            });
                          },
                          child: Text(
                            'Cancel Upload',
                            style: xAppBardTitle.copyWith(
                              color: Colors.white,
                              fontSize: 18.0,
                            ),
                          ),
                        ),
                        RaisedButton(
                          color: Colors.teal.shade600,
                          onPressed: () {
                            casesProvider
                                .checkImage(image: _image!)
                                .then((value) {
                              if (value == false) {
                                Fluttertoast.showToast(
                                  msg: 'Sorry..!! Could not perform the action',
                                  backgroundColor: Colors.red.shade900,
                                );
                              }
                            });
                          },
                          child: Text(
                            'Submit to Check',
                            style: xAppBardTitle.copyWith(
                              color: Colors.white,
                              fontSize: 18.0,
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 5.00),
                        Text(
                          'Add Location',
                          style: xAppBardTitle.copyWith(
                            color: Colors.yellow.shade900,
                          ),
                        ),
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
                                    _latitude = argument.latitude;
                                    _longitude = argument.longitude;
                                    _markers.add(
                                      Marker(
                                        draggable: true,
                                        markerId: MarkerId('NewLocation'),
                                        position: argument,
                                      ),
                                    );
                                  });
                                },
                                mapType: _currentMapType,
                                initialCameraPosition:
                                    MapUtility.initialPosition,
                                onMapCreated: (GoogleMapController controller) {
                                  _controller.complete(controller);
                                },
                                markers: _markers,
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            RaisedButton(
                              color: Colors.purple.shade900,
                              onPressed: () {
                                casesProvider.removeCheckedImage();
                                Navigator.pop(context);
                              },
                              child: Text(
                                'Cancel',
                                style: xAppBardTitle.copyWith(
                                  color: Colors.white,
                                  fontSize: 18.0,
                                ),
                              ),
                            ),
                            RaisedButton(
                              color: Colors.yellow.shade900,
                              onPressed: _latitude == null && _longitude == null
                                  ? null
                                  : _onSubmit,
                              child: Text(
                                'Submit',
                                style: xAppBardTitle.copyWith(
                                  color: Colors.white,
                                  fontSize: 18.0,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30.0),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
