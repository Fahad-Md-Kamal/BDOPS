import 'package:bdopsApp/models/donation.dart';
import 'package:bdopsApp/models/pagination.dart';
import 'package:bdopsApp/providers/donation_provider.dart';
import 'package:bdopsApp/shared/const.dart';
import 'package:bdopsApp/utils/paginator_const.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class DonationListView extends StatefulWidget {
  static const viewName = 'DonationListView';

  @override
  _DonationListViewState createState() => _DonationListViewState();
}

class _DonationListViewState extends State<DonationListView> {
  ScrollController _scrollController = ScrollController();
  Pagination _pagination = Pagination();
  int currentItem = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<DonationProvider>().emptyData());
    Future.microtask(
        () => context.read<DonationProvider>().fetchDonationList());
    _scrollController.addListener(() {
      if (_scrollController.position.maxScrollExtent ==
          _scrollController.position.pixels) {
        currentItem += xRequestItemLimit;
        if (currentItem < _pagination.count) {
          Provider.of<DonationProvider>(
            context,
            listen: false,
          ).fetchDonationList(
            offset: currentItem,
            limit: xRequestItemLimit,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'All donations',
          style: xAppBardTitle,
        ),
        centerTitle: true,
      ),
      body: Consumer<DonationProvider>(
        builder: (_, donationProvider, __) {
          _pagination = donationProvider.getDonationPagination;
          return donationProvider.getDonationList == null
              ? Container()
              : ListView.builder(
                  reverse: true,
                  controller: _scrollController,
                  itemCount: donationProvider.getDonationList.length,
                  itemBuilder: (context, index) {
                    Donation _donation =
                        donationProvider.getDonationList[index];

                    return ListTile(
                      leading: Icon(
                        FontAwesomeIcons.dollarSign,
                        color: Colors.orange.shade700,
                      ),
                      title: Text(
                        _donation.donatedBy,
                        style: xHighligtedText.copyWith(
                          fontSize: 22.0,
                        ),
                      ),
                      subtitle: Text(
                        _donation.postedOn.toString(),
                        style: xMidSizedText.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                      trailing: Text(
                        '\$ ${_donation.amount}',
                        style: xAppBardTitle.copyWith(
                          color: Colors.orange.shade800,
                        ),
                      ),
                    );
                  },
                );
        },
      ),
    );
  }
}
