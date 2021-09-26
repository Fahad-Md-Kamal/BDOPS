class Donation {
  int? id;
  String? donatedBy;
  int? amount;
  String? postedOn;

  Donation({this.id, this.donatedBy, this.amount, this.postedOn});

  Donation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    donatedBy = json['donated_by'];
    amount = json['amount'];
    postedOn = json['posted_on'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['donated_by'] = this.donatedBy;
    data['amount'] = this.amount;
    data['posted_on'] = this.postedOn;
    return data;
  }
}
