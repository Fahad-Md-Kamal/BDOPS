import 'dart:io';

import 'package:bdopsApp/models/blog_data.dart';
import 'package:bdopsApp/models/user.dart';
import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/widgets/api_fail_view.dart';
import 'package:bdopsApp/widgets/checkbox.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class BlogPostUpdateView extends StatefulWidget {
  static const viewName = 'BlogPostUpdateView';

  @override
  _BlogPostUpdateViewState createState() => _BlogPostUpdateViewState();
}

class _BlogPostUpdateViewState extends State<BlogPostUpdateView> {
  BlogPost? _blogPost = BlogPost();
  String? _imageUrl;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController _titleCtrl = TextEditingController();
  TextEditingController _contentCtrl = TextEditingController();

  final picker = ImagePicker();

  File? _image;

  void _getImage() async {
    final pickedFile = await picker.getImage(
      source: ImageSource.gallery,
    );
    setState(() {
      _image = File(pickedFile!.path);
    });
  }

  @override
  Widget build(BuildContext context) {
    User? _authUser = Provider.of<AuthProvider>(context).getAuthUser;
    return Scaffold(
      appBar: AppBar(
        elevation: 10,
        title: Text('Share Thought'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.symmetric(
            horizontal: 10.0,
            vertical: 50.0,
          ),
          child: Consumer<ForumProvider>(
            builder: (_, providerData, __) {
              _blogPost = providerData.getBlogPostDetail;
              if (_blogPost != null) {
                _titleCtrl.text = _blogPost!.title!;
                _contentCtrl.text = _blogPost!.content!;
              }
              return _blogPost == null
                  ? ApiFailedData(
                      message: providerData.getMessge,
                    )
                  : Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          TextFormField(
                            controller: _titleCtrl,
                            autofocus: true,
                            decoration: InputDecoration(
                              labelText: '* Blog Title',
                            ),
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'Blog Title is Required';
                              } else if (value.length > 100) {
                                return 'Title must be within 100 character';
                              }
                              return null;
                            },
                            onSaved: (value) {
                              _blogPost!.title = value;
                            },
                          ),
                          SizedBox(height: 20.0),
                          TextFormField(
                            controller: _contentCtrl,
                            keyboardType: TextInputType.multiline,
                            maxLines: null,
                            decoration: InputDecoration(
                              hintText: '(Post)',
                            ),
                            validator: (value) {
                              if (value!.length > 600) {
                                return 'Content must be within 600 characters';
                              }
                              if (_blogPost!.content == null && _image == null) {
                                return 'Blog content or Image is Required';
                              }
                              return null;
                            },
                            onSaved: (value) {
                              _blogPost!.content = value;
                            },
                          ),
                          SizedBox(height: 30.0),
                          Column(
                            children: [
                              SizedBox(height: 10.0),
                              _image == null
                                  ? RaisedButton.icon(
                                      onPressed: _getImage,
                                      icon: Icon(
                                        Icons.image,
                                        color: Colors.white,
                                      ),
                                      label: Text(
                                        _imageUrl == null
                                            ? 'Attach Image'
                                            : 'Change Image',
                                        style: xAppBardTitle.copyWith(
                                          color: Colors.white,
                                          fontSize: 18.0,
                                        ),
                                      ),
                                      color: Colors.teal.shade600,
                                    )
                                  : RaisedButton.icon(
                                      onPressed: () {
                                        setState(() {
                                          _image = null;
                                        });
                                      },
                                      icon: Icon(
                                        Icons.cancel,
                                        color: Colors.white,
                                      ),
                                      label: Text(
                                        _imageUrl == null
                                            ? 'Remove Image'
                                            : 'Keep Previous',
                                        style: xAppBardTitle.copyWith(
                                          color: Colors.white,
                                          fontSize: 18.0,
                                        ),
                                      ),
                                      color: Colors.orange.shade500,
                                    ),
                              SizedBox(height: 10.0),
                              _image == null
                                  ? Container()
                                  : Center(
                                      child: Image(
                                        image: FileImage(_image!),
                                      ),
                                    ),
                              _blogPost!.contentImage != null
                                  ? Column(
                                      children: [
                                        Text(
                                          'Blog Content Image',
                                          style: xAppBardTitle.copyWith(
                                              color: Colors.orange),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Image(
                                          image: NetworkImage(
                                            _blogPost!.contentImage!,
                                          ),
                                        ),
                                      ],
                                    )
                                  : Container(),
                            ],
                          ),
                          SizedBox(height: 50.0),
                          if (_authUser != null && _authUser.isStaff!)
                            ReUseableCheckboxTile(
                              role: _blogPost!.isApproved,
                              roleName: _blogPost!.isApproved == false
                                  ? 'Approve ?'
                                  : 'Block ?',
                              checkBoxCallback: (checkboxState) {
                                providerData.toggleApproval(_blogPost!);
                              },
                            ),
                          ReUseableRoundedButton(
                            buttonText: 'Update',
                            onPressed: () async {
                              bool result;

                              if (!_formKey.currentState!.validate()) {
                                return;
                              }
                              _formKey.currentState!.save();

                              result = await providerData.updateBlogPost(
                                blogPost: _blogPost!,
                                image: _image,
                              );
                              if (result == true) {
                                setState(() {
                                  _image = null;
                                });
                              }
                              Fluttertoast.showToast(
                                msg: result == true ? 'Success' : 'Failed',
                                toastLength: Toast.LENGTH_SHORT,
                                gravity: ToastGravity.BOTTOM,
                                timeInSecForIosWeb: 2,
                                backgroundColor: result == true
                                    ? Colors.green.shade700
                                    : Colors.red.shade700,
                                textColor: Colors.white,
                                fontSize: 16.0,
                              );
                            },
                          ),
                        ],
                      ),
                    );
            },
          ),
        ),
      ),
    );
  }
}
