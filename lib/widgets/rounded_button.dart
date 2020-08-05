import 'package:flutter/material.dart';

class ReUseableRoundedButton extends StatelessWidget {
  final String buttonText;
  final Function onPressed;

  ReUseableRoundedButton({@required this.buttonText, @required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 5.0,
      color: Colors.teal,
      borderRadius: BorderRadius.circular(30.0),
      child: MaterialButton(
        onPressed: onPressed,
        child: Text(
          buttonText,
          style: TextStyle(
            fontSize: 25.0,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
