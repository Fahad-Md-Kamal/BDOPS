import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/assignment_provider.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/views/userAssignments/assignments_list.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class AssignmentCreateForm extends StatefulWidget {
  final int caseNo;
  AssignmentCreateForm({this.caseNo});
  @override
  _AssignmentCreateFormState createState() => _AssignmentCreateFormState();
}

class _AssignmentCreateFormState extends State<AssignmentCreateForm> {
  User _selectedUser;
  bool _blankUser = false;
  List<User> _usersList = [];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.0,
        vertical: 60.0,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Text(
                'Create Assignment',
                style: TextStyle(
                  color: Colors.teal,
                  fontWeight: FontWeight.w900,
                  fontSize: 35.0,
                ),
              ),
            ),
            Consumer<UserProvider>(
              builder: (_, providerUserData, __) {
                _usersList = providerUserData.getUsersList;
                return Padding(
                  padding: EdgeInsets.only(left: 30.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.caseNo != null)
                        Text(
                          'Case No: #${widget.caseNo}',
                          style: xAppBardTitle.copyWith(
                            color: Colors.teal,
                          ),
                        ),
                      SizedBox(height: 30.0),
                      Text(
                        'Assign To :',
                        style: xAppBardTitle.copyWith(
                          color: Colors.teal,
                        ),
                      ),
                      DropdownButton(
                        hint: Text(
                          ' Select Staff ',
                          style: xAppBardTitle.copyWith(
                            color: Colors.teal,
                          ),
                        ),
                        iconSize: 35.0,
                        value: _selectedUser,
                        onChanged: (value) {
                          setState(() {
                            _selectedUser = value;
                          });
                        },
                        items: _usersList.map((value) {
                          return DropdownMenuItem(
                            value: value,
                            child: Text(
                              value.email.toString(),
                              style: xAppBardTitle.copyWith(
                                color: Colors.teal,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      Text(
                        _blankUser
                            ? 'Please assign an staff for this Assignment'
                            : '',
                        style: xHighligtedText.copyWith(
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 10.0),
            Consumer<AssignmentProvider>(
              builder: (_, providerAssignment, __) {
                return ReUseableRoundedButton(
                  buttonText: 'Submit',
                  onPressed: () {
                    if (_selectedUser != null) {
                      Assignment assignment = Assignment();
                      assignment.assignTo = _selectedUser.id;
                      assignment.issueCase = widget.caseNo ?? null;
                      providerAssignment
                          .createAssignment(assignment)
                          .then((value) => {
                                if (value == true)
                                  {
                                    Fluttertoast.showToast(
                                        msg:
                                            'Assignment Created.\n Go to assignment Detail to add tasks'),
                                    Navigator.pop(context),
                                  }
                              });
                    }
                    setState(() {
                      _blankUser = true;
                    });
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
