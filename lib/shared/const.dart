import 'package:flutter/material.dart';

const String baseUrl = 'http://192.168.0.100:8000';

const TextStyle xAppBardTitle = TextStyle(
  fontSize: 25.0,
  fontWeight: FontWeight.bold,
);

const TextStyle xSideNavbuttonText = TextStyle(
  color: Colors.white,
  fontWeight: FontWeight.bold,
  fontSize: 18.0,
);

const TextStyle xSideNavTileText = TextStyle(
  color: Colors.teal,
  fontWeight: FontWeight.bold,
  fontSize: 22.0,
);

class XLayoutDesignConsts {
  static BoxShadow boxShadow() {
    return BoxShadow(
      color: Colors.grey.withOpacity(0.5),
      blurRadius: 5,
      spreadRadius: 0,
      offset: Offset(-1, 5),
    );
  }
}
