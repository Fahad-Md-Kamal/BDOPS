import 'package:flutter/material.dart';

class TwoButtonConfirmationDialog extends StatelessWidget {
  TwoButtonConfirmationDialog({
    @required this.dialogTitle,
    this.dialogContent = '',
    @required this.redBtnTitle,
    @required this.tealBtnTitle,
    @required this.redBtnOnpress,
    @required this.tealBtnOnpress,
  });

  final String dialogTitle;
  final String dialogContent;
  final String redBtnTitle;
  final String tealBtnTitle;
  final Function redBtnOnpress;
  final Function tealBtnOnpress;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(dialogTitle),
      content: Text(dialogContent),
      actions: [
        FlatButton(
          color: Colors.red,
          onPressed: redBtnOnpress,
          child: Text(
            redBtnTitle,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.0,
            ),
          ),
        ),
        FlatButton(
          color: Colors.teal,
          onPressed: tealBtnOnpress,
          child: Text(
            tealBtnTitle,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.0,
            ),
          ),
        ),
      ],
    );
  }
}
