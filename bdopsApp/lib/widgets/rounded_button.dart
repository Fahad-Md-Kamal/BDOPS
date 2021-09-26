import 'package:flutter/material.dart';

class ReUseableRoundedButton extends StatelessWidget {
  final String buttonText;
  final Function onPressed;
  final Color buttonColor;

  ReUseableRoundedButton({
    required this.buttonText,
    required this.onPressed,
    this.buttonColor = Colors.teal,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 5.0,
      color: buttonColor,
      borderRadius: BorderRadius.circular(30.0),
      child: MaterialButton(
        onPressed: onPressed as void Function()?,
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
