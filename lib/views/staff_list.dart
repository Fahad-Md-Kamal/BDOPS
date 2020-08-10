import 'package:bdopsApp/widgets/sidenav.dart';
import 'package:flutter/material.dart';

class StaffView extends StatefulWidget {
  static const viewName = 'StaffView';

  @override
  _StaffViewState createState() => _StaffViewState();
}

class _StaffViewState extends State<StaffView> {
  bool _searchaMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _searchaMode == false
            ? Text('Staff\s List')
            : TextField(
                autofocus: true,
                cursorColor: Colors.white,
                onSubmitted: (String value) async {
                  await showDialog<void>(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: const Text('Thanks!'),
                        content: Text('You typed "$value".'),
                        actions: <Widget>[
                          FlatButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text('OK'),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: TextStyle(
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  hintText: 'Search . . .',
                  hintStyle: TextStyle(color: Colors.white),
                  border: InputBorder.none,
                ),
              ),
        actions: [
          _searchaMode == false
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      _searchaMode = true;
                    });
                  },
                  icon: Icon(Icons.search),
                )
              : IconButton(
                  onPressed: () {
                    setState(() {
                      _searchaMode = false;
                    });
                  },
                  icon: Icon(
                    Icons.cancel,
                    color: Colors.tealAccent,
                  ),
                ),
          RaisedButton.icon(
            onPressed: () {},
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
              'Add User',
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
      body: ListView.builder(
        itemCount: 101,
        itemBuilder: (context, index) {
          return Container(
            // padding: EdgeInsets.symmetric(horizontal: 20.0),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  width: .9,
                  color: Colors.yellow.shade700,
                ),
              ),
            ),
            child: ListTile(
              leading: Image.network('https://via.placeholder.com/150'),
              title: Center(child: Text('Title $index')),
              subtitle: Center(child: Text('$index')),
              trailing: Text('Admin'),
              contentPadding: EdgeInsets.symmetric(horizontal: 20.0),
              visualDensity: VisualDensity.adaptivePlatformDensity,
              isThreeLine: false,
              onTap: () {
                print('pressed ${[index]}');
              },
            ),
          );
        },
      ),
    );
  }
}
