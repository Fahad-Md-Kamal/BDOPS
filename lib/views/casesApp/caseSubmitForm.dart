import 'dart:io';

import 'package:bdopsApp/providers/casesProvider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class CaseSubmitFormView extends StatefulWidget {
  static const String viewName = "CaseSubmitFormView";

  @override
  _CaseSubmitFormViewState createState() => _CaseSubmitFormViewState();
}

class _CaseSubmitFormViewState extends State<CaseSubmitFormView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final picker = ImagePicker();

  File _image;

  void _getImage() async {
    final pickedFile = await picker.getImage(source: ImageSource.gallery);
    setState(() {
      _image = File(pickedFile.path);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Consumer<CasesProvider>(builder: (_, casesProvider, __) {
          return Form(
            key: _formKey,
            child: ListView(
              children: [
                SizedBox(height: 10.0),
                if (_image == null)
                  Container(
                    alignment: Alignment.center,
                    child: Icon(Icons.image,
                        size: 100, color: Colors.grey.shade300),
                  )
                else if (casesProvider.getCheckedImageResult != null)
                  Center(
                    child: Image(
                      image: NetworkImage(
                        casesProvider.getCheckedImageResult.image,
                      ),
                    ),
                  )
                else
                  Center(
                    child: Image(
                      image: FileImage(_image),
                    ),
                  ),
                SizedBox(height: 10.0),
                if (_image == null)
                  RaisedButton.icon(
                    onPressed: _getImage,
                    icon: Icon(
                      Icons.image,
                      color: Colors.white,
                    ),
                    label: Text(
                      'Upload Image To Check',
                      style: xAppBardTitle.copyWith(
                        color: Colors.white,
                        fontSize: 18.0,
                      ),
                    ),
                    color: Colors.teal.shade600,
                  )
                else if (casesProvider.getCheckedImageResult == null)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RaisedButton(
                        color: Colors.yellow.shade900,
                        onPressed: () {
                          setState(() {
                            _image = null;
                          });
                        },
                        child: Text(
                          'Cancel Upload',
                          style: xAppBardTitle.copyWith(
                            color: Colors.white,
                            fontSize: 18.0,
                          ),
                        ),
                      ),
                      RaisedButton(
                        color: Colors.teal.shade600,
                        onPressed: () {
                          casesProvider.checkImage(image: _image);
                        },
                        child: Text(
                          'Submit to Check',
                          style: xAppBardTitle.copyWith(
                            color: Colors.white,
                            fontSize: 18.0,
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      RaisedButton(
                        color: Colors.red.shade300,
                        onPressed: () {
                          casesProvider.removeCheckedImage();
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Cancel Submission',
                          style: xAppBardTitle.copyWith(
                            color: Colors.white,
                            fontSize: 18.0,
                          ),
                        ),
                      ),
                    ],
                  )
              ],
            ),
          );
        }),
      ),
    );
  }
}
