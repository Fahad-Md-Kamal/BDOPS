import 'package:flutter/material.dart';

class ReUseableFormInputField extends StatelessWidget {
  final Function validators;
  final Function onSaved;
  final Function onChanged;
  final String labelText;
  final bool obsecureText;
  final TextEditingController controller;

  ReUseableFormInputField({
    @required this.labelText,
    this.validators,
    this.onSaved,
    this.onChanged,
    this.controller,
    this.obsecureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obsecureText,
      decoration: InputDecoration(labelText: labelText),
      validator: validators,
      onSaved: onSaved,
      onChanged: onChanged,
      controller: controller,
    );
  }
}
