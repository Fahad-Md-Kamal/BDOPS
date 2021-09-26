import 'package:bdopsApp/models/CasesModels.dart';
import 'package:bdopsApp/providers/casesProvider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/views/casesApp/caseDetail.dart';
import 'package:bdopsApp/views/casesApp/caseSubmitForm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CaseListView extends StatefulWidget {
  static const String viewName = "CaseListView";

  @override
  _CaseListViewState createState() => _CaseListViewState();
}

class _CaseListViewState extends State<CaseListView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() => context.read<CasesProvider>().emptydata());
    Future.microtask(() => context.read<CasesProvider>().fetchAllCases());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cases List',
          style: xAppBardTitle,
        ),
        actions: [
          RaisedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, CaseSubmitFormView.viewName);
            },
            color: Colors.yellow.shade900,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(100.0),
                topLeft: Radius.circular(100.0),
              ),
            ),
            icon: Icon(
              Icons.add,
              size: 25.0,
              color: Colors.white,
            ),
            label: Text(
              'Post New Case',
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      drawer: AppSideNav(),
      body: Consumer<CasesProvider>(
        builder: (_, casesData, __) {
          return ListView.builder(
            itemCount: casesData.getCasesList.length,
            itemBuilder: (context, index) {
              CaseDetail _caseObject = casesData.getCasesList[index];
              if (index == 0) {
                return Column(
                  children: [
                    // ListTile(
                    //   title: TextField(
                    //     textAlign: TextAlign.center,
                    //     decoration: InputDecoration(
                    //       icon: Icon(Icons.search),
                    //       hintText: 'Search..',
                    //     ),
                    //   ),
                    //   trailing: RaisedButton.icon(
                    //     onPressed: () {
                    //       Navigator.pushNamed(
                    //           context, CaseSubmitFormView.viewName);
                    //     },
                    //     icon: Icon(
                    //       Icons.add,
                    //       color: Colors.white,
                    //     ),
                    //     label: Text(
                    //       'search',
                    //       style: xHighligtedText.copyWith(
                    //         color: Colors.white,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    Divider(
                      height: 10.0,
                    ),
                    CasesListItem(caseObject: _caseObject),
                  ],
                );
              } else {
                return CasesListItem(caseObject: _caseObject);
              }
            },
          );
        },
      ),
    );
  }
}

class CasesListItem extends StatelessWidget {
  CasesListItem({required this.caseObject});
  final CaseDetail caseObject;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        Provider.of<CasesProvider>(
          context,
          listen: false,
        ).fetchCaseDetail(caseObject.id);
        Navigator.pushNamed(context, CaseDetailView.viewName);
      },
      leading: Image.network(caseObject.checkedImage!.image!),
      title: Text('Case # ${caseObject.id}'),
      subtitle: Text('${caseObject.user!.email}\n${caseObject.postedOn}'),
      trailing: caseObject.isSolved == false
          ? Icon(
              Icons.warning,
              color: Colors.red.shade700,
            )
          : Icon(
              Icons.check,
              color: Colors.green,
            ),
    );
  }
}
