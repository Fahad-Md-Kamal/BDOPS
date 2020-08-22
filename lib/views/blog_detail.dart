import 'package:bdopsApp/providers/forum_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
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
          body: providerData.getBlogPostDetail == null
              ? Center(
                  child: Container(
                  child: SpinKitDoubleBounce(
                    color: Colors.orange,
                    size: 150,
                  ),
                ))
              : Text(providerData.getBlogPostDetail.title),
        );
      },
    );
  }
}
