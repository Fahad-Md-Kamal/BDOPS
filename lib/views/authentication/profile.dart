import 'dart:io';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/widgets/api_fail_view.dart';
import 'package:bdopsApp/widgets/readonly_text.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:progress_dialog/progress_dialog.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';

class Profile extends StatefulWidget {
  static String viewName = 'Profile';

  @override
  _ProfileState createState() => _ProfileState();
}

ProgressDialog pr;

class _ProfileState extends State<Profile> {
  File _image;
  final picker = ImagePicker();

  TextEditingController _usernameController = TextEditingController();
  TextEditingController _firstnameController = TextEditingController();
  TextEditingController _lastnameController = TextEditingController();

  void _getImage() async {
    final pickedFile = await picker.getImage(source: ImageSource.gallery);
    setState(() {
      _image = File(pickedFile.path);
    });
  }

  User _user = User();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _user = Provider.of<AuthProvider>(context).getAuthUser;
  }

  // TODO: loggin out Bug Fix

  @override
  Widget build(BuildContext context) {
    _usernameController.text = _user.username;
    _firstnameController.text = _user.firstName;
    _lastnameController.text = _user.lastName;

    pr = ProgressDialog(context);
    pr.style(message: 'Updating Profile');

    return Consumer<AuthProvider>(
      builder: (_, providerData, __) => Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          centerTitle: true,
          title: Text(
            providerData.getAuthUser.username ?? providerData.getAuthUser.email,
            style: TextStyle(
              fontSize: 25.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        drawer: AppSideNav(),
        body: providerData.getAuthUser == null
            ? ApiFailedData(message: providerData.getMessage)
            : SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 10.0,
                      horizontal: 30.0,
                    ),
                    alignment: Alignment.topCenter,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            IconButton(
                              onPressed: _getImage,
                              tooltip: 'Pick Image',
                              icon: Icon(
                                FontAwesomeIcons.upload,
                                color: Colors.yellow.shade700,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(bottom: 30.0),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100.0),
                                boxShadow: [
                                  BoxShadow(
                                      color:
                                          _user.image == null && _image == null
                                              ? Colors.white
                                              : Colors.grey,
                                      spreadRadius: 3,
                                      blurRadius: 10,
                                      offset: Offset(0, 8)),
                                ],
                              ),
                              // check if the new file to upload is null
                              child: _image != null
                                  ? CircleAvatar(
                                      maxRadius: 80.0,
                                      backgroundImage: FileImage(_image),
                                    )
                                  // Check if the user's profile pic is empty
                                  : providerData.getAuthUser.image == null
                                      ? Icon(
                                          FontAwesomeIcons.userCircle,
                                          size: 150,
                                          color: Colors.teal,
                                        )
                                      // if not empty show user profilse pic from API
                                      : CircleAvatar(
                                          maxRadius: 80.0,
                                          backgroundImage: NetworkImage(
                                            providerData.getAuthUser.image,
                                          ),
                                        ),
                            ),
                            _image == null
                                ? SizedBox(
                                    width: 70.0,
                                  )
                                : IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _image = null;
                                      });
                                    },
                                    tooltip: 'Pick Image',
                                    icon: Icon(
                                      Icons.cancel,
                                      color: Colors.red.shade500,
                                    ),
                                  ),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ReadOnlyTextField(
                              text: _user.email,
                              colors: Colors.teal.shade700,
                              fontSize: 22.0,
                            ),
                            ReadOnlyTextField(
                              text: 'NID: ' + _user.nid,
                              colors: Colors.grey.shade600,
                              fontSize: 16.0,
                            ),
                          ],
                        ),
                        Divider(
                          color: Colors.yellow.shade600,
                          thickness: 6.0,
                        ),
                        ReUserableTextControllarField(
                          labelText: 'Username',
                          controller: _usernameController,
                        ),
                        ReUserableTextControllarField(
                          controller: _firstnameController,
                          labelText: 'First Name',
                        ),
                        ReUserableTextControllarField(
                          controller: _lastnameController,
                          labelText: 'Last Name',
                        ),
                        SizedBox(
                          height: 30.0,
                        ),
                        ReUseableRoundedButton(
                          buttonText: 'UPDATE',
                          onPressed: () async {
                            await pr.show();
                            _user.username = _usernameController.text;
                            _user.firstName = _firstnameController.text;
                            _user.lastName = _lastnameController.text;

                            var result = await providerData.updateProfile(
                              user: _user,
                              image: _image,
                            );

                            if (result == true) {
                              setState(() {
                                _image = null;
                              });
                              Fluttertoast.showToast(
                                msg: 'Profile Updated Successfully',
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.BOTTOM,
                                timeInSecForIosWeb: 2,
                                backgroundColor: Colors.green.shade700,
                                textColor: Colors.white,
                                fontSize: 16.0,
                              );
                            } else {
                              Fluttertoast.showToast(
                                msg: providerData.getMessage,
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.BOTTOM,
                                timeInSecForIosWeb: 2,
                                backgroundColor: Colors.red.shade300,
                                textColor: Colors.white,
                                fontSize: 16.0,
                              );
                            }
                            pr.hide();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

class ReUserableTextControllarField extends StatelessWidget {
  ReUserableTextControllarField({
    @required this.controller,
    @required this.labelText,
    this.hintText,
  });

  final TextEditingController controller;
  final String hintText;
  final String labelText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      autocorrect: false,
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        labelStyle: TextStyle(
          fontSize: 20.0,
          color: Colors.teal,
        ),
      ),
    );
  }
}
