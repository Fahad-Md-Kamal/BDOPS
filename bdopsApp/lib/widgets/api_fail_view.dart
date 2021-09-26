import 'package:bdopsApp/shared/const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ApiFailedData extends StatelessWidget {
  final String? message;

  ApiFailedData({required this.message});

  @override
  Widget build(BuildContext context) {
    return message == null
        ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                child: SpinKitThreeBounce(
                  color: Colors.red,
                ),
              ),
            ],
          )
        : Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  message!,
                  style: xAppBardTitle.copyWith(
                    color: Colors.grey.shade400,
                    fontSize: 30.0,
                  ),
                ),
                Icon(
                  FontAwesomeIcons.sadCry,
                  size: 150.0,
                  color: Colors.grey.shade400,
                ),
              ],
            ),
          );
  }
}
