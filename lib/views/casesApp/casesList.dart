import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/views/casesApp/caseSubmitForm.dart';
import 'package:flutter/material.dart';

String img =
    'https://1.bp.blogspot.com/-0nj23Qx1LRs/XVO7GKY69OI/AAAAAAAAASE/UvyTpKvYiy85_nG0mM9RJBoYnGz9Sq1dwCLcBGAs/s320/1%2B%25281%2529.jpg';

class CaseListView extends StatefulWidget {
  static const String viewName = "CaseListView";

  @override
  _CaseListViewState createState() => _CaseListViewState();
}

class _CaseListViewState extends State<CaseListView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: AppSideNav(),
      body: ListView.builder(
        itemCount: 101,
        itemBuilder: (context, index) {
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
                    onPressed: () {
                      Navigator.pushNamed(context, CaseSubmitFormView.viewName);
                    },
                    icon: Icon(
                      Icons.add,
                      color: Colors.white,
                    ),
                    label: Text(
                      'Case',
                      style: xHighligtedText.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Divider(
                  height: 50.0,
                ),
                CasesListItem(caseIndex: index),
              ],
            );
          } else {
            return CasesListItem(caseIndex: index);
          }
        },
      ),
    );
  }
}

class CasesListItem extends StatelessWidget {
  CasesListItem({@required this.caseIndex});
  final int caseIndex;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {},
      leading: Image.network(img),
      title: Text('Case # $caseIndex'),
      subtitle: Text('10-October-2020'),
      trailing: Text('Fahad Md Kamal'),
    );
  }
}
