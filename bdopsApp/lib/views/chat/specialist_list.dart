import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/providers/user_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/views/chat/specialist_chat.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class SpecialistListView extends StatefulWidget {
  static const viewName = 'SpecialistListView';

  @override
  _SpecialistListViewState createState() => _SpecialistListViewState();
}

class _SpecialistListViewState extends State<SpecialistListView> {
  ScrollController _scrollController = ScrollController();
  Pagination _pagination = Pagination();
  int currentItem = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(() => context.read<UserProvider>().emptydata());
    Future.microtask(() => context.read<UserProvider>().fetchUsersList(
          isSpecialist: true,
        ));
    _scrollController.addListener(() {
      if (_scrollController.position.maxScrollExtent ==
          _scrollController.position.pixels) {
        currentItem += 5;
        if (currentItem < _pagination.count!) {
          Provider.of<UserProvider>(
            context,
            listen: false,
          ).fetchUsersList(
            isSpecialist: true,
            limit: 1,
            offset: currentItem,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Specialist List',
          style: xAppBardTitle,
        ),
        centerTitle: true,
      ),
      drawer: AppSideNav(),
      body: Consumer<UserProvider>(
        builder: (_, dataProvider, __) {
          return ListView.builder(
            controller: _scrollController,
            padding: EdgeInsets.symmetric(vertical: 20.0),
            itemCount: dataProvider.getUsersList!.length,
            itemBuilder: (context, index) {
              var user = dataProvider.getUsersList![index];
              return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SpecialistChatView(
                          specialistId: user.id,
                        ),
                      ),
                    );
                  },
                  leading: user.image != null
                      ? Image.network(user.image!)
                      : Icon(FontAwesomeIcons.clinicMedical),
                  title: Text(user.email!),
                  trailing: Column(
                    children: [
                      Text('Rating'),
                      Icon(
                        FontAwesomeIcons.star,
                        size: 15.0,
                        color: Colors.yellow.shade900,
                      ),
                    ],
                  ));
            },
          );
        },
      ),
    );
  }
}
