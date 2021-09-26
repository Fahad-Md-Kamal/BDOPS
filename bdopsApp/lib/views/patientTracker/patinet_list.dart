import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/providers/patient_track_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/utils/paginator_const.dart';
import 'package:bdopsApp/views/patientTracker/patient_detail.dart';
import 'package:bdopsApp/views/patientTracker/patinent_form.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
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
        if (currentItem < _pagination.count!) {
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
      appBar: AppBar(
        title: Text('Patient\'s List'),
        centerTitle: true,
        actions: [
          RaisedButton.icon(
            label: Text(
              'add patient',
              style: xMidSizedText.copyWith(color: Colors.white),
            ),
            icon: Icon(
              Icons.supervised_user_circle,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.pushNamed(context, PatientFormView.viewName);
            },
          )
        ],
      ),
      drawer: AppSideNav(),
      body: Consumer<PatientTrackerProvider>(
        builder: (_, patientTrackerProvider, __) {
          return ListView.builder(
            controller: _scrollController,
            itemCount: patientTrackerProvider.getPatientList.length,
            itemBuilder: (context, index) {
              var patient = patientTrackerProvider.getPatientList[index];
              return ListTile(
                onTap: () {
                  patientTrackerProvider
                      .fetchPatientDetail(patient.id)
                      .then((value) {
                    if (value == true) {
                      Navigator.pushNamed(context, PatientDetailView.viewName);
                    } else {
                      Fluttertoast.showToast(
                        msg: patientTrackerProvider.getMessage!,
                        backgroundColor: Colors.red,
                      );
                    }
                  });
                },
                // TODO: This should be updated with real data.
                leading: Text(patient.name!),
                title: Text(patient.postedOn!),
                subtitle: Text(patient.storedBy!.email!),
                trailing: Text(
                  patient.isStillPositive == true ? "Positive" : "Negetive",
                ),
              );
            },
          );
        },
      ),
    );
  }
}
