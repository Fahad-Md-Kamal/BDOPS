import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/models/task.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/assignment_provider.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/views/userAssignments/task_form.dart';
import 'package:bdopsApp/widgets/confirmation_dialog.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AssignmentDetail extends StatefulWidget {
  static const String viewName = "AssignmentDetail";

  @override
  _AssignmentDetailState createState() => _AssignmentDetailState();
}

class _AssignmentDetailState extends State<AssignmentDetail> {
  User? _selectedUser;
  List<User>? _usersList = [];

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
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Consumer<AssignmentProvider>(
          builder: (_, providerData, __) {
            User _authUser = Provider.of<AuthProvider>(context).getAuthUser!;
            Assignment _assignmentDetail = providerData.getDetailAssignment;
            return ListView(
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
                                _assignmentDetail.assignedTo!.email!,
                                style: xAppBardTitle.copyWith(
                                  color: Colors.teal,
                                ),
                              ),
                            ],
                          ),
                          ReUseAbleSeperator(),
                          if (_authUser.isAuthority!)
                            Wrap(
                              children: [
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
                                      onChanged: (dynamic value) {
                                        setState(() {
                                          _selectedUser = value;
                                        });
                                      },
                                      items: _usersList!.map((value) {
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
                                if (_selectedUser != null)
                                  IconButton(
                                    color: Colors.red,
                                    onPressed: () {
                                      setState(() {
                                        _selectedUser = null;
                                      });
                                    },
                                    icon: Icon(Icons.cancel),
                                  )
                              ],
                            ),
                        ],
                      ),
                    ),
                    SizedBox(height: 40.0),
                    Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(
                        horizontal: 30.0,
                        vertical: 5.0,
                      ),
                      color: Colors.teal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'TASKS',
                            style: xAppBardTitle.copyWith(
                              color: Colors.white,
                            ),
                          ),
                          if (_authUser.isAuthority!)
                            RaisedButton.icon(
                              color: Colors.orange.shade600,
                              onPressed: () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (BuildContext context) =>
                                      AddTaskForm(),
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
                            )
                        ],
                      ),
                    ),
                    if (_assignmentDetail.assignmentTasks!.length > 0)
                      for (Task _task in _assignmentDetail.assignmentTasks!)
                        TaskTile(task: _task),
                  ],
                ),
                SizedBox(height: 50),
                ReUseableRoundedButton(
                  buttonColor: Colors.teal,
                  buttonText: 'Update',
                  onPressed: () {
                    var userId = _selectedUser == null
                        ? _assignmentDetail.assignTo
                        : _selectedUser!.id;
                    providerData.updateAssignment(
                      assignment: _assignmentDetail,
                      userId: userId,
                    );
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
}

class TaskTile extends StatelessWidget {
  const TaskTile({
    Key? key,
    required Task task,
  })  : _task = task,
        super(key: key);

  final Task _task;

  @override
  Widget build(BuildContext context) {
    User? _authUser = Provider.of<AuthProvider>(context).getAuthUser;

    return Consumer<AssignmentProvider>(
      builder: (_, providerData, __) {
        return ListTile(
          leading: Checkbox(
            activeColor: Colors.orange,
            value: _task.isDone,
            onChanged: (value) {
              providerData.toggleTask(_task);
            },
          ),
          title: GestureDetector(
            onTap: () {
              providerData.toggleTask(_task);
            },
            onLongPress: () {
              if (_authUser!.isAuthority!)
                TaskNameUpdateForm.fieldEditingDialogForm(
                  context: context,
                  task: _task,
                );
            },
            child: Text(
              _task.taskName!,
              style: xMidSizedText.copyWith(
                color: _task.isDone! ? Colors.grey : Colors.orange.shade600,
                decoration: _task.isDone! ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          trailing: _authUser!.isAuthority == false
              ? SizedBox()
              : IconButton(
                  icon: Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    ConfirmationDialog.confirmationDialog(
                      context: context,
                      dialogTitle: 'Confirm',
                      dialogContent: 'Do you really want to delete the task ?',
                      redButtonPress: () {
                        providerData.deleteTask(taskId: _task.id);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
        );
      },
    );
  }
}

class TaskNameUpdateForm {
  static Future fieldEditingDialogForm({
    required BuildContext context,
    required Task task,
  }) {
    final _formKey = GlobalKey<FormState>();
    String? _newTaskName;
    TextEditingController _taskController = TextEditingController();
    _taskController.text = task.taskName!;

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Stack(
            // overflow: Overflow.visible,
            clipBehavior: Clip.none,
            children: <Widget>[
              Positioned(
                right: -40.0,
                top: -40.0,
                child: InkResponse(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: CircleAvatar(
                    child: Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                    backgroundColor: Colors.red,
                  ),
                ),
              ),
              Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      'Update Task',
                      style: xHighligtedText,
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: TextFormField(
                        controller: _taskController,
                        autofocus: true,
                        keyboardType: TextInputType.multiline,
                        maxLines: null,
                        validator: (value) {
                          return value!.isEmpty
                              ? 'Task name cannot be empty'
                              : null;
                        },
                        onSaved: (newValue) {
                          _newTaskName = newValue;
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Consumer<AssignmentProvider>(
                        builder: (_, assignmentProvider, __) {
                          return RaisedButton(
                            color: Colors.orange.shade800,
                            child: Text(
                              "Update",
                              style: xAppBardTitle.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                assignmentProvider.updateTask(
                                  taskId: task.id,
                                  taskName: _newTaskName,
                                );
                                Navigator.pop(context);
                              }
                            },
                          );
                        },
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
