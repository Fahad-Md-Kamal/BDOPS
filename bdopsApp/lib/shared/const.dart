import 'package:flutter/material.dart';

// const String baseUrl = 'http://192.168.0.102:8000';
const String baseUrl = 'https://fmkprojfinal.pythonanywhere.com';

const stripeKey = 'pk_test_K05P8fUTdXXbEEqMiLAmbjie00UpDcH7J0';

const TextStyle xAppBardTitle = TextStyle(
  fontSize: 25.0,
  fontWeight: FontWeight.bold,
);

const TextStyle xSideNavbuttonText = TextStyle(
  color: Colors.white,
  fontWeight: FontWeight.bold,
  fontSize: 18.0,
);

const TextStyle xSideNavTileText = TextStyle(
  color: Colors.teal,
  fontWeight: FontWeight.bold,
  fontSize: 22.0,
);

const xHighligtedText = TextStyle(
  color: Colors.teal,
  fontWeight: FontWeight.w600,
);

const xMidSizedText = TextStyle(
  color: Colors.black,
  fontSize: 15.0,
  fontWeight: FontWeight.w600,
);

class XLayoutDesignConsts {
  static BoxShadow boxShadow() {
    return BoxShadow(
      color: Colors.grey.withOpacity(0.5),
      blurRadius: 5,
      spreadRadius: 0,
      offset: Offset(-1, 5),
    );
  }
}

class ReUseAbleSeperator extends StatelessWidget {
  const ReUseAbleSeperator({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: Colors.grey.shade400,
      thickness: 1.0,
      indent: 5,
      height: 10,
      endIndent: 5,
    );
  }
}
