import 'package:bdopsApp/models/donation.dart';
import 'package:bdopsApp/providers/donation_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/views/donation/donation_list.dart';
import 'package:bdopsApp/views/donation/donation_webform.dart';
import 'package:bdopsApp/widgets/rounded_button.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class DonationSessionFormView extends StatefulWidget {
  static const viewName = 'DonationSessionFormView';

  @override
  _DonationSessionFormViewState createState() =>
      _DonationSessionFormViewState();
}

class _DonationSessionFormViewState extends State<DonationSessionFormView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<DonationProvider>().emptyData());
    Future.microtask(
        () => context.read<DonationProvider>().fetchDonationList());
  }

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> _formKey = GlobalKey();
    double _amount;
    String _donatorName;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Donations',
          style: xAppBardTitle,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(FontAwesomeIcons.donate),
            onPressed: () {
              Navigator.pushNamed(context, DonationListView.viewName);
            },
          ),
        ],
      ),
      drawer: AppSideNav(),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 20.0,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  margin: EdgeInsets.only(
                    top: 60.0,
                    bottom: 40.0,
                  ),
                  padding: EdgeInsets.only(
                    top: 10.0,
                    bottom: 10.0,
                  ),
                  color: Colors.orange,
                  child: Text(
                    'Make Contribution For The Assistance of Good Work',
                    style: xAppBardTitle.copyWith(
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Who is Donating ?',
                  ),
                  textAlign: TextAlign.center,
                  onSaved: (newValue) {
                    _donatorName = newValue;
                  },
                  validator: (value) {
                    return value.isEmpty
                        ? 'Please enter donator\'s name'
                        : null;
                  },
                ),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Please Enter Amount',
                  ),
                  textAlign: TextAlign.center,
                  onSaved: (newValue) {
                    _amount = double.parse(newValue);
                  },
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    return value.isEmpty
                        ? 'Please enter the amount to donate'
                        : null;
                  },
                ),
                SizedBox(height: 30.0),
                Consumer<DonationProvider>(
                  builder: (_, dataProvider, __) {
                    return ReUseableRoundedButton(
                      buttonText: 'Complete Donation',
                      onPressed: () async {
                        if (_formKey.currentState.validate()) {
                          _formKey.currentState.save();
                          dataProvider.emptyData();
                          dataProvider
                              .createDonationSession(
                            amount: _amount,
                            donatorName: _donatorName,
                          )
                              .then((value) {
                            if (value) {
                              Navigator.pushNamed(
                                context,
                                DonationWebView.viewName,
                              );
                            }
                          });
                        }
                      },
                    );
                  },
                ),
                SizedBox(height: 30.0)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
