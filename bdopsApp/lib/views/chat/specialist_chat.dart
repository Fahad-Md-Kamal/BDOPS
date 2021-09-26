import 'package:bdopsApp/providers/auth_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SpecialistChatView extends StatefulWidget {
  static const viewName = 'SpecialistChatView';

  final int? specialistId;

  SpecialistChatView({this.specialistId});

  @override
  _SpecialistChatViewState createState() => _SpecialistChatViewState();
}

class _SpecialistChatViewState extends State<SpecialistChatView> {
  List<dynamic> messageList = [];
  String? _token;

  @override
  void initState() {
    getToken();
    super.initState();
  }

  Future<String?> getToken() async {
    final preferences = await SharedPreferences.getInstance();
    setState(() {
      _token = preferences.getString('accessToken');
    });
    return _token;
  }

  WebViewController? _controller;

  @override
  Widget build(BuildContext context) {
    print(widget.specialistId);
    return Scaffold(
      appBar: AppBar(),
      // drawer: AppSideNav(),
      body: _token == null
          ? Container()
          : Consumer<AuthProvider>(
              builder: (_, dataProvider, __) {
                return WebView(
                  initialUrl:
                      '$baseUrl/chat/${dataProvider.getAuthUser!.id}/${widget.specialistId}/$_token/',
                  javascriptMode: JavascriptMode.unrestricted,
                  onWebViewCreated: (controller) {
                    _controller = controller;
                    // return _controller;
                  },
                );
              },
            ),
    );
  }
}
