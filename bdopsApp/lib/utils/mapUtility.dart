import 'package:bdopsApp/models/CasesModels.dart';
import 'package:bdopsApp/models/patientTracking.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapUtility {
  MapUtility();

  static final CameraPosition initialPosition = CameraPosition(
    target: LatLng(23.6493249, 90.4830689),
    zoom: 13.0,
  );

  Marker createMarker({
    required CaseDetail caseItem,
    Function? onTap,
  }) {
    return Marker(
      markerId: MarkerId(caseItem.id.toString()),
      position: LatLng(caseItem.lat!, caseItem.lng!),
      infoWindow: InfoWindow(
        title: 'Posted on: ${caseItem.postedOn}',
        snippet: 'Posted by: ${caseItem.user!.email}',
      ),
      onTap: onTap as void Function()?,
    );
  }

  Circle createCircle(
      {required LatLng latLng, required String circleId, required Color circleColor}) {
    return Circle(
      circleId: CircleId(circleId),
      center: LatLng(latLng.latitude, latLng.longitude),
      fillColor: circleColor,
      radius: 500,
      strokeWidth: 0,
    );
  }

  Marker createWarnedAreaMarker({
    required WarnedAreas warnedAreas,
    String? patinetName,
    Function? onTap,
  }) {
    return Marker(
      alpha: .5,
      markerId: MarkerId(warnedAreas.id.toString()),
      position: LatLng(warnedAreas.lat!, warnedAreas.lng!),
      infoWindow: InfoWindow(
        title: 'Posted on: ${warnedAreas.postedOn}',
        snippet: patinetName == null ? '' : 'Patient Name: $patinetName',
      ),
      onTap: onTap as void Function()?,
    );
  }

  Circle createWarnedAreaCircle(
      {required LatLng latLng, required String circleId, required Color circleColor}) {
    return Circle(
      circleId: CircleId(circleId),
      center: LatLng(latLng.latitude, latLng.longitude),
      fillColor: circleColor,
      radius: 500,
      strokeWidth: 0,
    );
  }
}
