import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ReUseableCircularAvaterImage extends StatelessWidget {
  ReUseableCircularAvaterImage({this.imageLink});

  final String imageLink;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 10.0,
            offset: Offset(0, 8), // changes position of shadow
          ),
        ],
      ),
      child: imageLink == null
          ? Icon(
              FontAwesomeIcons.userAlt,
              size: 120.0,
              color: Colors.teal.shade600,
            )
          : CircleAvatar(
              radius: 120,
              backgroundImage: NetworkImage(imageLink),
            ),
    );
  }
}
