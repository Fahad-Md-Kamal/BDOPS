import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/providers/patient_track_provider.dart';
import 'package:bdopsApp/services/patientTrackingService.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/utils/paginator_const.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PatientListView extends StatefulWidget {
  static String viewName = 'PatientListView';

  @override
  _PatientListViewState createState() => _PatientListViewState();
}

class _PatientListViewState extends State<PatientListView> {
  ScrollController _scrollController = ScrollController();
  Pagination _pagination = Pagination();
  int currentItem = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<PatientTrackerProvider>().emptydata(),
    );
    Future.microtask(
      () => context.read<PatientTrackerProvider>().fetchPatientList(),
    );
    _scrollController.addListener(() {
      if (_scrollController.position.maxScrollExtent ==
          _scrollController.position.pixels) {
        currentItem += xRequestItemLimit;
        if (currentItem < _pagination.count) {
          Provider.of<PatientTrackerProvider>(
            context,
            listen: false,
          ).fetchPatientList(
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
      body: Consumer<PatientTrackerProvider>(
        builder: (_, patientTrackerProvider, __) {
          return ListView.builder(
            controller: _scrollController,
            itemCount: patientTrackerProvider.getPatientList.length,
            itemBuilder: (context, index) {
              return ListTile(
                onTap: () {},
                // TODO: This should be updated with real data.
                leading: Text('Patient Name'),
                title: Text('Identified on'),
                subtitle: Text('Stored By'),
                trailing: Text('Is Still Positive'),
              );
            },
          );
        },
      ),
    );
  }
}
