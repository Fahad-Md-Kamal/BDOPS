import 'package:flutter/material.dart';

class ReadOnlyTextField extends StatelessWidget {
  ReadOnlyTextField({
    this.text,
    this.colors,
    this.fontSize,
  });

  final String? text;
  final Color? colors;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      text!,
      style: TextStyle(
        color: colors,
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
