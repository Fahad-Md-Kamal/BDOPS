import 'package:bdopsApp/models/assignment.dart';
import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/providers/assignment_provider.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/utils/paginator_const.dart';
import 'package:bdopsApp/views/userAssignments/assignment_creation_form.dart';
import 'package:bdopsApp/views/userAssignments/assignment_detail.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class AssignmentsView extends StatefulWidget {
  static const String viewName = 'AssignmentsView';

  @override
  _AssignmentsViewState createState() => _AssignmentsViewState();
}

class _AssignmentsViewState extends State<AssignmentsView> {
  ScrollController _scrollController = ScrollController();
  Pagination _pagination = Pagination();
  int currentItem = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() => context.read<AssignmentProvider>().emptyData());

    Future.microtask(
        () => context.read<AssignmentProvider>().fetchAllAssignments());

    _scrollController.addListener(() {
      if (_scrollController.position.maxScrollExtent ==
          _scrollController.position.pixels) {
        currentItem += 5;
        if (currentItem < _pagination.count) {
          Provider.of<AssignmentProvider>(
            context,
            listen: false,
          ).fetchAllAssignments(
            offset: currentItem,
            limit: xRequestItemLimit,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: AppSideNav(),
      body: Consumer<AssignmentProvider>(
        builder: (_, providerData, __) {
          _pagination = providerData.getAssignmentPagination;
          return ListView.builder(
            controller: _scrollController,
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
                              showModalBottomSheet(
                                context: context,
                                builder: (BuildContext context) =>
                                    AssignmentCreateForm(),
                              );
                            }
                          });
                        },
                        icon: Icon(
                          FontAwesomeIcons.plus,
                          color: Colors.white,
                        ),
                        label: Text(
                          'Create',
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
      onLongPress: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              content: Text(
                'Do You want to Delet this assignment ?',
                style: xAppBardTitle.copyWith(
                  color: Colors.red.shade900,
                ),
              ),
              actions: [
                RaisedButton.icon(
                  color: Colors.red,
                  onPressed: () {
                    Provider.of<AssignmentProvider>(
                      context,
                      listen: false,
                    )
                        .deleteAssignment(
                      assignmentId: _assignment.id,
                    )
                        .then((value) {
                      if (value) {
                        AlertDialog(
                          content: Text(
                            'Assignment Deleted',
                            style: TextStyle(
                              color: Colors.orange,
                            ),
                          ),
                        );
                      }
                    });
                  },
                  icon: Icon(
                    Icons.delete,
                    color: Colors.white,
                  ),
                  label: Text(
                    'YES',
                    style: xMidSizedText.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
                RaisedButton.icon(
                  color: Colors.teal,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.cancel,
                    color: Colors.white,
                  ),
                  label: Text(
                    'CANCEL',
                    style: xMidSizedText.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
      onTap: () {
        var userProvider = Provider.of<UserProvider>(
          context,
          listen: false,
        );

        userProvider.emptydata();
        userProvider.fetchUsersList(
          isStaff: true,
        );

        Provider.of<AssignmentProvider>(
          context,
          listen: false,
        )
            .fetchSingleAssignment(
          assignmentId: _assignment.id,
        )
            .then((value) {
          if (value == true) {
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
