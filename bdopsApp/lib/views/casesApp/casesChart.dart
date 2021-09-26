// import 'package:bdopsApp/models/chartData.dart';
// import 'package:bdopsApp/providers/casesProvider.dart';
// import 'package:bdopsApp/shared/const.dart';
// import 'package:bdopsApp/shared/sidenav.dart';
// // import 'package:charts_flutter/flutter.dart' as charts;
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:url_launcher/url_launcher.dart';

// class CasesChartView extends StatefulWidget {
//   static const viewName = 'CasesChartView';
//   @override
//   _CasesChartViewState createState() => _CasesChartViewState();
// }

// class _CasesChartViewState extends State<CasesChartView> {
//   List<charts.Series>? seriesList;
//   late List<charts.Series<ChartData, String>> series;

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     setState(() {
//       var data = Provider.of<CasesProvider>(context).getChartData;
//       series = [
//         charts.Series(
//           id: "Subscribers",
//           data: data,
//           domainFn: (ChartData series, _) => series.label,
//           measureFn: (ChartData series, _) => series.count,
//         )
//       ];
//     });

//     return Scaffold(
//       appBar: AppBar(),
//       drawer: AppSideNav(),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Center(
//               child: Text(
//                 'Cases Raised per month Fequency',
//                 style: xHighligtedText.copyWith(
//                   color: Colors.teal.shade500,
//                   fontSize: 20.0,
//                 ),
//               ),
//             ),
//             SizedBox(height: 20.0),
//             Card(
//               elevation: 10.0,
//               margin: EdgeInsets.all(10.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   Container(
//                     width: 300.0,
//                     height: 300.0,
//                     child: charts.BarChart(
//                       series,
//                       animate: true,
//                     ),
//                   ),
//                   RaisedButton(
//                     child: Text(
//                       'Download Report',
//                       style: xHighligtedText.copyWith(
//                         color: Colors.white,
//                         fontSize: 20.0,
//                       ),
//                     ),
//                     onPressed: _launchURL,
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   _launchURL() async {
//     const url = '$baseUrl/report/';
//     if (await canLaunch(url)) {
//       await launch(url);
//     } else {
//       throw 'Could not launch $url';
//     }
//   }
// }
