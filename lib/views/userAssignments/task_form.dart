import 'package:bdopsApp/models/task.dart';
import 'package:bdopsApp/providers/assignment_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

String _taskName = '';

class AddTaskForm extends StatefulWidget {
  @override
  _AddTaskFormState createState() => _AddTaskFormState();
}

class _AddTaskFormState extends State<AddTaskForm> {
  Task _task = Task();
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
        child: Consumer<AssignmentProvider>(
          builder: (_, providedAssignmentData, __) {
            var _assignment = providedAssignmentData.getDetailAssignment;
            _task.assignment = _assignment.id;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    ' Add Task to Assignment \n" ${_assignment.id.toString()} "',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.teal,
                      fontWeight: FontWeight.w900,
                      fontSize: 25.0,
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
                    _task.taskName = newValue;
                  },
                ),
                SizedBox(height: 30.0),
                ReUseableRoundedButton(
                  buttonText: 'Submit',
                  onPressed: () {
                    if (_formKey.currentState.validate()) {
                      _formKey.currentState.save();
                      providedAssignmentData.createTask(task: _task);
                      Navigator.pop(context);
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
