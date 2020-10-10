import 'dart:io';

import 'package:bdopsApp/services/casesApiService.dart';
import 'package:bdopsApp/services/forum_api_service.dart';
import 'package:flutter/widgets.dart';

class CasesProvider with ChangeNotifier {
  // POST: Image to check
  Future checkImage({@required File image}) {
    CasesApiService().checkImage(image: image);
  }
  // POST: Case to Store
  // GET: get all Cases
  // GET: get single single case
}
