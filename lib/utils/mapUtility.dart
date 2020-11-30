import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapUtility {
  MapUtility();

  static final CameraPosition initialPosition = CameraPosition(
    target: LatLng(23.6493249, 90.4830689),
    zoom: 13.0,
  );

  Marker createMarker(
      {@required LatLng latLng,
      @required String markerId,
      Function onTap,
      title = '',
      snippet = ''}) {
    return Marker(
      markerId: MarkerId(markerId),
      position: LatLng(latLng.latitude, latLng.longitude),
      infoWindow: InfoWindow(
        title: title,
        snippet: snippet,
      ),
      onTap: onTap,
    );
  }

  Circle createCircle(
      {@required LatLng latLng, @required String circleId, Color circleColor}) {
    return Circle(
      circleId: CircleId(circleId),
      center: LatLng(latLng.latitude, latLng.longitude),
      fillColor: circleColor,
      radius: 500,
      strokeWidth: 0,
    );
  }
}
//  Color.fromRGBO(255, 0, 0, -80)
