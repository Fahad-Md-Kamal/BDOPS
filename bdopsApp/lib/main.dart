import 'package:bdopsApp/providers/assignment_provider.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/casesProvider.dart';
import 'package:bdopsApp/providers/donation_provider.dart';
import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/providers/patient_track_provider.dart';
import 'package:bdopsApp/views/authentication/login.dart';
import 'package:bdopsApp/views/authentication/profile.dart';
import 'package:bdopsApp/views/authentication/registration.dart';
import 'package:bdopsApp/views/casesApp/caseDetail.dart';
import 'package:bdopsApp/views/casesApp/caseSubmitForm.dart';
import 'package:bdopsApp/views/casesApp/casesChart.dart';
import 'package:bdopsApp/views/casesApp/casesList.dart';
import 'package:bdopsApp/views/chat/chat.dart';
import 'package:bdopsApp/views/chat/specialist_chat.dart';
import 'package:bdopsApp/views/chat/specialist_list.dart';
import 'package:bdopsApp/views/cluster_view.dart';
import 'package:bdopsApp/views/donation/donation_list.dart';
import 'package:bdopsApp/views/donation/donation_session_form.dart';
import 'package:bdopsApp/views/donation/donation_webform.dart';
import 'package:bdopsApp/views/forumApp/blog_form.dart';
import 'package:bdopsApp/views/forumApp/blog_update_form.dart';
import 'package:bdopsApp/views/forumApp/blogs_list.dart';
import 'package:bdopsApp/views/patientTracker/patient_detail.dart';
import 'package:bdopsApp/views/patientTracker/patinent_form.dart';
import 'package:bdopsApp/views/patientTracker/patinet_list.dart';
import 'package:bdopsApp/views/splesh_screen.dart';
import 'package:bdopsApp/views/userAssignments/assignment_detail.dart';
import 'package:bdopsApp/views/userAssignments/assignments_list.dart';
import 'package:bdopsApp/views/users/staff_list.dart';
import 'package:bdopsApp/views/users/user_detail.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/user_provider.dart';
import 'views/forumApp/blog_detail.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(),
        ),
        ChangeNotifierProvider<UserProvider>(
          create: (_) => UserProvider(),
        ),
        ChangeNotifierProvider<ForumProvider>(
          create: (_) => ForumProvider(),
        ),
        ChangeNotifierProvider<AssignmentProvider>(
          create: (_) => AssignmentProvider(),
        ),
        ChangeNotifierProvider<DonationProvider>(
          create: (_) => DonationProvider(),
        ),
        ChangeNotifierProvider<CasesProvider>(
          create: (_) => CasesProvider(),
        ),
        ChangeNotifierProvider<PatientTrackerProvider>(
          create: (_) => PatientTrackerProvider(),
        ),
      ],
      child: Bdops(),
    ),
  );
}

class Bdops extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.teal,
        buttonColor: Colors.orange,
      ),
      initialRoute: BdopsSplashView.viewName,
      routes: {
        BdopsSplashView.viewName: (context) => BdopsSplashView(),
        ClusterView.viewName: (context) => ClusterView(),
        RegisterView.viewName: (context) => RegisterView(),
        LoginView.viewName: (context) => LoginView(),
        Profile.viewName: (context) => Profile(),
        StaffView.viewName: (context) => StaffView(),
        UserDetailView.viewName: (context) => UserDetailView(),
        BlogListView.viewName: (context) => BlogListView(),
        BlogPostDetailView.viewName: (context) => BlogPostDetailView(),
        BlogPostCreateView.viewName: (context) => BlogPostCreateView(),
        BlogPostUpdateView.viewName: (context) => BlogPostUpdateView(),
        AssignmentsView.viewName: (context) => AssignmentsView(),
        AssignmentDetail.viewName: (context) => AssignmentDetail(),
        DonationSessionFormView.viewName: (context) =>
            DonationSessionFormView(),
        DonationWebView.viewName: (context) => DonationWebView(),
        DonationListView.viewName: (context) => DonationListView(),
        SpecialistChatView.viewName: (context) => SpecialistChatView(),
        SpecialistListView.viewName: (context) => SpecialistListView(),
        CaseListView.viewName: (context) => CaseListView(),
        CaseSubmitFormView.viewName: (context) => CaseSubmitFormView(),
        CaseDetailView.viewName: (context) => CaseDetailView(),
        CasesChartView.viewName: (context) => CasesChartView(),
        PatientListView.viewName: (context) => PatientListView(),
        PatientDetailView.viewName: (context) => PatientDetailView(),
        PatientFormView.viewName: (context) => PatientFormView(),
        ChatView.viewName: (context) => ChatView(),
      },
    );
  }
}
