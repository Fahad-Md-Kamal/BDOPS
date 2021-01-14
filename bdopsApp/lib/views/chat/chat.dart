import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/status.dart' as status;

class ChatView extends StatefulWidget {
  static const viewName = 'ChatView';

  @override
  _ChatViewState createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  @override
  void initState() {
    super.initState();
    startSocket();
  }

  void startSocket() async {
    final channel = IOWebSocketChannel.connect('ws://$baseUrl/ws/chat/hello/');
    channel.stream.listen(
      (event) {
        channel.sink.add('Received!');
        channel.sink.close(status.goingAway);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppSideNav(),
      body: ListView(),
    );
  }
}
