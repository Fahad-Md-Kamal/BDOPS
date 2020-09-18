import 'dart:convert';

import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';

// String token =
//     'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ0b2tlbl90eXBlIjoiYWNjZXNzIiwiZXhwIjoxNjAwMzAzOTI1LCJqdGkiOiJmMmYzZDhiYzYxNDk0ZWFmYjNlYzdhYjJiMGRlZTdmNCIsInVzZXJfaWQiOjh9.PP86cn2ZcAAP5nhkwy5JzeS5f0qWFG-_5l-XXCfKCUw';

class SpecialistListView extends StatefulWidget {
  static const viewName = 'SpecialistListView';

  // final channel = IOWebSocketChannel.connect(
  //   "ws://192.168.0.101:8000/ws/chat/8/?token=$token",
  // );

  @override
  _SpecialistListViewState createState() => _SpecialistListViewState();
}

class _SpecialistListViewState extends State<SpecialistListView> {
  List<dynamic> messageList = [];
  String _token;

  @override
  void initState() {
    getToken();
    super.initState();
  }

  Future<String> getToken() async {
    final preferences = await SharedPreferences.getInstance();
    setState(() {
      _token = preferences.getString('accessToken');
    });
  }

  WebViewController _controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      drawer: AppSideNav(),
      body: _token == null
          ? Container()
          : WebView(
              initialUrl: initialUrl,
              javascriptMode: JavascriptMode.unrestricted,
              onWebViewCreated: (controller) => _controller = controller,
              // onPageFinished: (String url) {
              //   print(url);
              //   if (url == initialUrl) {
              //     _redirectToChat();
              //   }
              // },
              // navigationDelegate: (NavigationRequest request) {
              //   if (request.url.startsWith('https://success.com')) {
              //     donationProvider.storeDonationData();
              //     Navigator.pop(context);
              //   } else if (request.url.startsWith('https://cancel.com')) {
              //     Navigator.pop(context);
              //   }
              //   return NavigationDecision.navigate;
              // },
            ),
    );

    // Padding(
    //   padding: EdgeInsets.symmetric(
    //     horizontal: 10.0,
    //   ),
    //   child: ListView(
    //     scrollDirection: Axis.vertical,
    //     children: [
    //       StreamBuilder(
    //         builder: (context, snapshot) {
    //           if (snapshot.hasData) {
    //             return Text(snapshot.data);
    //           }
    //           return Text('no data');
    //         },
    //       ),
    //       TextFormField(
    //         controller: _textCtrlr,
    //       ),
    //       RaisedButton(
    //         onPressed: () {
    //           if (_textCtrlr.text.isNotEmpty) {
    //             var text_data;
    //             text_data['message'] = _textCtrlr.text;
    //             text_data['user_id'] = 8;
    //             text_data['username'] = 'fahima';
    //             widget.channel.sink.add(text_data);
    //           }
    //         },
    //       ),
    //     ],
    //   ),
    // ),
  }

//   void _redirectToChat() {
//     final redirectToCheckoutJs = '''
//       <!DOCTYPE html>
// <html>
// <head>
//     <meta charset="utf-8"/>
//     <title>Chat Room</title>
// </head>
// <body>
//     <textarea id="chat-log" cols="100" rows="20"></textarea><br>
//     <input id="chat-message-input" type="text" size="100"><br>
//     <input id="chat-message-submit" type="button" value="Send">
//     {{ room_name|json_script:"room-name" }}
//     "Mobile View"
//     <script>
//         const roomName = JSON.parse(document.getElementById('room-name').textContent);

//         const chatSocket = new WebSocket(
//             'ws://'
//             + window.location.host
//             + '/ws/chat/'
//             + roomName
//             + '/'
//             + '?token='
//             + '$_token'
//         );

//         chatSocket.onmessage = function(e) {
//             const data = JSON.parse(e.data);
//             document.querySelector('#chat-log').value += ('['+ data.username +'] ' + data.message + '\n');
//         };

//         chatSocket.onopen = function(e) {

//         }

//         chatSocket.onclose = function(e) {
//             console.error('Chat socket closed unexpectedly');
//         };

//         document.querySelector('#chat-message-input').focus();
//         document.querySelector('#chat-message-input').onkeyup = function(e) {
//             if (e.keyCode === 13) {  // enter, return
//                 document.querySelector('#chat-message-submit').click();
//             }
//         };

//         document.querySelector('#chat-message-submit').onclick = function(e) {
//             const messageInputDom = document.querySelector('#chat-message-input');
//             const message = messageInputDom.value;
//             chatSocket.send(JSON.stringify({
//                 'message': message
//             }));
//             messageInputDom.value = '';
//         };
//     </script>
// </body>
// </html>

//       ''';
//   }

  String get initialUrl => '$baseUrl/chat/8/$_token/';
  // 'data:text/html;base64,${base64Encode(Utf8Encoder().convert(kStripeHtmlPage))}';
}

const kStripeHtmlPage = '''
<!DOCTYPE html>
<html>
<head><title>Stripe checkout</title></head>
<body>
Please wait .... <br>
Rediracting To Donation Form
</body>
</html>
''';
