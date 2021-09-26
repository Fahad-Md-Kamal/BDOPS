class Pagination {
  int? count;
  String? next;
  String? previous;

  Pagination({this.count, this.next, this.previous});

  Pagination.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    next = json['next'];
    previous = json['previous'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    data['next'] = this.next.toString();
    data['previous'] = this.previous.toString();

    return data;
  }
}
