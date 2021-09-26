import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/casesProvider.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/views/userAssignments/assignment_creation_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CaseDetailView extends StatefulWidget {
  static const String viewName = "CaseDetailView";

  @override
  _CaseDetailViewState createState() => _CaseDetailViewState();
}

class _CaseDetailViewState extends State<CaseDetailView> {
  @override
  Widget build(BuildContext context) {
    var _autUser = Provider.of<AuthProvider>(context).getAuthUser;
    return Scaffold(
      appBar: AppBar(),
      body: Consumer<CasesProvider>(
        builder: (_, casesProvider, __) {
          var _detailCase = casesProvider.getDetailCase!;
          return ListView(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 35.00),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Center(
                      child: Text(
                        'Case No: #${_detailCase.id}',
                        style: xAppBardTitle.copyWith(
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        'This case is  ${_detailCase.isSolved == true ? 'Solved' : 'Not - Solved'}',
                        style: xMidSizedText.copyWith(
                          fontSize: 20.00,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Image.network(_detailCase.checkedImage!.image!),
                    SizedBox(height: 10.0),
                    Center(
                      child: Text(
                        'Lengitude & Longitude',
                        style: xHighligtedText.copyWith(
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                    SizedBox(height: 30.0),
                    Text(
                      'Submitted By: ${casesProvider.getDetailCase!.user!.email}',
                      style: xMidSizedText.copyWith(
                        fontSize: 20.00,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      'Submitted On: ${casesProvider.getDetailCase!.postedOn}',
                      style: xMidSizedText.copyWith(
                        fontSize: 20.00,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 40.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (_autUser != null)
                          if (_detailCase.isApproved! &&
                              (_autUser.isAuthority == true ||
                                  _autUser.isStaff == true))
                            RaisedButton(
                              color: _detailCase.isSolved == true
                                  ? Colors.teal.shade700
                                  : Colors.purple.shade900,
                              onPressed: () {
                                casesProvider.caseUpdate(
                                  caseState: CaseState.Solved,
                                );
                              },
                              child: Text(
                                _detailCase.isSolved != true
                                    ? 'Solved'
                                    : 'Not Solved',
                                style: xMidSizedText.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        if (_autUser != null)
                          if (_detailCase.isApproved! &&
                              (_autUser.isAuthority == true ||
                                  _autUser.isStaff == true))
                            RaisedButton(
                              color: Colors.yellow.shade900,
                              onPressed: () {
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
                                          AssignmentCreateForm(
                                        caseNo: _detailCase.id,
                                      ),
                                    );
                                  }
                                });
                              },
                              child: Text(
                                'Assign Task',
                                style: xMidSizedText.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        if (_autUser!.isAuthority == true ||
                            _autUser.isStaff == true)
                          _detailCase.isApproved == false
                              ? RaisedButton(
                                  color: Colors.green.shade600,
                                  onPressed: () {
                                    casesProvider.caseUpdate(
                                      caseState: CaseState.Approve,
                                    );
                                  },
                                  child: Text(
                                    'Approve',
                                    style: xMidSizedText.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                )
                              : RaisedButton(
                                  color: Colors.red.shade600,
                                  onPressed: () {
                                    casesProvider.caseUpdate(
                                      caseState: CaseState.Approve,
                                    );
                                  },
                                  child: Text(
                                    'Dismiss',
                                    style: xMidSizedText.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// Image.network(detailCase.checkedImage.image)
