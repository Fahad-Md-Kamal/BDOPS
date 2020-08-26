import 'package:bdopsApp/models/comments.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ConfirmationDialog {
  static Future confirmationDialog({
    @required BuildContext context,
    @required CommentModel comment,
    @required Function redButtonPress,
    @required String dialogTitle,
  }) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Text(
            dialogTitle,
            style: xHighligtedText.copyWith(
              color: Colors.teal,
            ),
          ),
          actions: [
            RaisedButton.icon(
              color: Colors.red,
              onPressed: redButtonPress,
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
          ],
        );
      },
    );
  }
}
