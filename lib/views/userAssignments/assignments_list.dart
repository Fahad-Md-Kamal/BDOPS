import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/providers/assignment_provider.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/views/userAssignments/assignment_Detail.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class AssignmentsView extends StatefulWidget {
  static const String viewName = 'AssignmentsView';

  @override
  _AssignmentsViewState createState() => _AssignmentsViewState();
}

class _AssignmentsViewState extends State<AssignmentsView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() => context.read<AssignmentProvider>().emptyData());
    Future.microtask(
        () => context.read<AssignmentProvider>().fetchAllAssignments());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: AppSideNav(),
      body: Consumer<AssignmentProvider>(
        builder: (_, providerData, __) {
          return ListView.builder(
            itemCount: providerData.getAssignmentsList.length,
            itemBuilder: (context, index) {
              var _assignment = providerData.getAssignmentsList[index];
              if (index == 0) {
                return Column(
                  children: [
                    ListTile(
                      title: TextField(
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          icon: Icon(Icons.search),
                          hintText: 'Search..',
                        ),
                      ),
                      trailing: RaisedButton.icon(
                        color: Colors.teal,
                        onPressed: () {
                          // TODO: Create Assignment Form
                        },
                        icon: Icon(
                          FontAwesomeIcons.plus,
                          color: Colors.white,
                        ),
                        label: Text(
                          'Add Task',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15.0),
                    AssignmentListTile(assignment: _assignment),
                  ],
                );
              } else {
                return AssignmentListTile(assignment: _assignment);
              }
            },
          );
        },
      ),
    );
  }
}

class AssignmentListTile extends StatelessWidget {
  const AssignmentListTile({
    Key key,
    @required Assignment assignment,
  })  : _assignment = assignment,
        super(key: key);

  final Assignment _assignment;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        var userProvider = Provider.of<UserProvider>(
          context,
          listen: false,
        );
        userProvider.emptydata();
        userProvider
            .fetchUsersList(
          isStaff: true,
        )
            .then((result) {
          if (result == true) {
            Navigator.pushNamed(
              context,
              AssignmentDetail.viewName,
            );
          }
        });
      },
      child: Card(
        elevation: 5.0,
        margin: EdgeInsets.only(bottom: 15.0, top: 2),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 60.0,
            vertical: 30.0,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Assignment No:',
                    style: xMidSizedText,
                  ),
                  // Assignment Number
                  Text(
                    _assignment.id.toString(),
                    style: xMidSizedText,
                  ),
                ],
              ),
              SizedBox(height: 10.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Task(s):',
                    style: xMidSizedText,
                  ),
                  // Total Tasks sent from the backend
                  Text(
                    _assignment.totalTasks.toString(),
                    style: xMidSizedText,
                  ),
                ],
              ),
              SizedBox(height: 10.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Assigned By:',
                    style: xMidSizedText,
                  ),
                  // Task Created By the backend
                  Flexible(
                    child: Text(
                      _assignment.createdBy.email,
                      style: xMidSizedText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
