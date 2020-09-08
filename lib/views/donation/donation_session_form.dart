import 'package:bdopsApp/providers/donation_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/shared/sidenav.dart';
import 'package:bdopsApp/views/donation/donation_webform.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DonationSessionFormView extends StatelessWidget {
  static const viewName = 'DonationSessionFormView';

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> _formKey = GlobalKey();
    double _amount;
    String _donatorName;
    return Scaffold(
      appBar: AppBar(),
      drawer: AppSideNav(),
      body: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 20.0,
        ),
        child: SingleChildScrollView(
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
                    return RaisedButton(
                      color: Colors.teal,
                      onPressed: () async {
                        dataProvider.storeDonationData();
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
                      child: Text(
                        'Complete Donation',
                        style: xAppBardTitle.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
