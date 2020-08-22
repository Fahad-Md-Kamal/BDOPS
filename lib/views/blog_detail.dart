import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BlogPostDetailView extends StatelessWidget {
  static String viewName = 'BlogPostDetailView';
  @override
  Widget build(BuildContext context) {
    return Consumer<ForumProvider>(
      builder: (__, providerData, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Blog Detail'),
            centerTitle: true,
          ),
          body: Text(providerData.getBlogList[1].title),
        );
      },
    );
  }
}
