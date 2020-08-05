import 'package:flutter/material.dart';

class ReUseableFormInputField extends StatelessWidget {
  final String labelText;
  final Function validators;
  final Function onSaved;
  final bool obsecureText;

  ReUseableFormInputField({
    @required this.labelText,
    @required this.validators,
    this.onSaved,
    this.obsecureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obsecureText,
      decoration: InputDecoration(labelText: labelText),
      validator: validators,
      onSaved: onSaved,
    );
  }
}
