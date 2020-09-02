import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/assignment_provider.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/views/userAssignments/task_form.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AssignmentDetail extends StatefulWidget {
  static const String viewName = "AssignmentDetail";

  @override
  _AssignmentDetailState createState() => _AssignmentDetailState();
}

class _AssignmentDetailState extends State<AssignmentDetail> {
  User _selectedUser;
  List<User> _usersList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Assignment',
          style: xAppBardTitle,
        ),
        centerTitle: true,
      ),
      floatingActionButton: RaisedButton.icon(
        color: Colors.orange.shade800,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) => AddTaskForm(),
          );
        },
        icon: Icon(
          Icons.add,
          color: Colors.white,
        ),
        label: Text(
          'Add Task',
          style: xMidSizedText.copyWith(
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Consumer<AssignmentProvider>(
          builder: (_, providerData, __) {
            Assignment _assignmentDetail = providerData.getDetailAssignment;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        top: 30.0,
                        left: 30.0,
                        right: 20.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Assignment Code:',
                            style: xAppBardTitle.copyWith(
                              color: Colors.teal,
                            ),
                          ),
                          Text(
                            _assignmentDetail.id.toString(),
                            style: xAppBardTitle.copyWith(
                              color: Colors.teal,
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: 40.0),
                    Padding(
                      padding: EdgeInsets.only(
                        top: 30.0,
                        left: 30.0,
                        right: 20.0,
                      ),
                      child: Wrap(
                        children: [
                          Wrap(
                            children: [
                              Text(
                                'Assigned To:',
                                style: xAppBardTitle.copyWith(
                                  color: Colors.teal,
                                ),
                              ),
                              Text(
                                _assignmentDetail.assignedTo.email,
                                style: xAppBardTitle.copyWith(
                                  color: Colors.teal,
                                ),
                              ),
                            ],
                          ),
                          ReUseAbleSeperator(),
                          Consumer<UserProvider>(
                            builder: (_, providerUserData, __) {
                              _usersList = providerUserData.getUsersList;
                              return DropdownButton(
                                hint: Text(
                                  ' Change Staff ?',
                                  style: xAppBardTitle.copyWith(
                                    color: Colors.orange,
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
                                      style: xHighligtedText.copyWith(
                                        color: Colors.orange,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 40.0),
                    Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(5.0),
                      color: Colors.teal,
                      child: Text(
                        'TASKS',
                        style: xAppBardTitle.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    if (_assignmentDetail.tasks.length > 0)
                      ListTile(
                        leading: Checkbox(
                          value: val,
                          onChanged: (value) {
                            setState(() {
                              this.val = value;
                            });
                          },
                        ),
                        title: GestureDetector(
                          onTap: () {
                            setState(() {
                              val = !val;
                            });
                          },
                          child: Text(
                            'Task Detail Goes Here Task Detail Goes Here Task Detail Goes Here Task Detail Goes Here Task Detail Goes Here Task Detail Goes Here Task Detail Goes Here Task Detail Goes Here Task Detail Goes Here ',
                            style: xMidSizedText,
                          ),
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
                          onPressed: () {
                            print('Delete');
                          },
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 50),
                if (_selectedUser != null)
                  ReUseableRoundedButton(
                    buttonText: 'Update',
                    onPressed: () {
                      Provider.of<AssignmentProvider>(context, listen: false)
                          .updateAssignment(
                        assignmentId: _assignmentDetail.id,
                        userId: _selectedUser.id,
                      );
                      setState(() {
                        _selectedUser = null;
                      });
                    },
                  ),
                SizedBox(height: 5),
              ],
            );
          },
        ),
      ),
    );
  }

  var val = true;
}
