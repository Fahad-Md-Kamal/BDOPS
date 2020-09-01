import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/assignment_provider.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/views/userAssignments/task_form.dart';
import 'package:bdopsApp/widgets/checkbox.dart';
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Consumer<AssignmentProvider>(
                  builder: (_, providerData, __) {
                    return Padding(
                      padding: EdgeInsets.only(
                        top: 30.0,
                        left: 40.0,
                        right: 20.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Assignment :',
                            style: xAppBardTitle.copyWith(
                              color: Colors.teal,
                            ),
                          ),
                          Text(
                            '1',
                            style: xAppBardTitle.copyWith(
                              color: Colors.teal,
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 40.0),
                Consumer<UserProvider>(
                  builder: (_, providerUserData, __) {
                    _usersList = providerUserData.getUsersList;
                    return Padding(
                      padding: EdgeInsets.only(left: 30.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 8.0),
                            child: Text(
                              'Assign To :',
                              style: xAppBardTitle.copyWith(
                                color: Colors.teal,
                              ),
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
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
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
            SizedBox(height: 50),
            ReUseableRoundedButton(
              buttonText: 'Submit',
              onPressed: () {},
            ),
            SizedBox(height: 5),
          ],
        ),
      ),
    );
  }

  var val = true;
}
