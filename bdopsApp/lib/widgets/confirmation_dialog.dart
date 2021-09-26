import 'package:bdopsApp/shared/const.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ConfirmationDialog {
  static Future confirmationDialog({
    required BuildContext context,
    required String dialogContent,
    required Function redButtonPress,
    required String dialogTitle,
  }) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Center(
            child: Text(
              dialogTitle,
              style: xAppBardTitle.copyWith(
                color: Colors.red.shade900,
              ),
            ),
          ),
          content: Text(
            dialogContent,
            style: xAppBardTitle.copyWith(
              color: Colors.orange,
            ),
          ),
          actions: [
            RaisedButton.icon(
              color: Colors.red,
              onPressed: redButtonPress as void Function()?,
              icon: Icon(
                FontAwesomeIcons.trashAlt,
                color: Colors.white,
              ),
              label: Text(
                'Delete',
                style: xAppBardTitle.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(width: 10),
            RaisedButton.icon(
              color: Colors.teal,
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                FontAwesomeIcons.windowClose,
                color: Colors.white,
              ),
              label: Text(
                'Cancel',
                style: xAppBardTitle.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(width: 5),
          ],
        );
      },
    );
  }
}
