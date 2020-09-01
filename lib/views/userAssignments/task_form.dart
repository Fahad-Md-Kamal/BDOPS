import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';

String _taskName = '';

class AddTaskForm extends StatefulWidget {
  @override
  _AddTaskFormState createState() => _AddTaskFormState();
}

class _AddTaskFormState extends State<AddTaskForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.0,
        vertical: 60.0,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Text(
                'Task Form',
                style: TextStyle(
                  color: Colors.teal,
                  fontWeight: FontWeight.w900,
                  fontSize: 35.0,
                ),
              ),
            ),
            SizedBox(height: 30),
            TextFormField(
              keyboardType: TextInputType.multiline,
              maxLines: null,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: 'Task Name',
              ),
              style: TextStyle(
                fontSize: 20.0,
              ),
              validator: (value) {
                return value.isEmpty ? 'Please Enter Task Name' : null;
              },
              onSaved: (newValue) {
                _taskName = newValue;
              },
            ),
            SizedBox(height: 30.0),
            ReUseableRoundedButton(
              buttonText: 'Submit',
              onPressed: () {
                if (_formKey.currentState.validate()) {
                  _formKey.currentState.save();
                  print(_taskName);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
