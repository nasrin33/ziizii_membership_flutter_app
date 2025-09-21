class SubscriptionsListModel {
  SubscriptionsListModel({
    int? id,
    String? kidName,
    String? lastScan,
    String? subscriptionDate,
    String? validTill,
    String? method,
    String? outlet,


  }) {
    _id = id;
    _kidName = kidName;
    _lastScan = lastScan;
    _subscriptionDate = subscriptionDate;
    _validTill = validTill;
    _method = method;
    _outlet = outlet;


  }

  SubscriptionsListModel.fromJson(dynamic json) {
    _id = json['id'];
    _kidName = json['kid_name'];
    _lastScan = json['created_at'];
    _subscriptionDate = json['updated_at'];
    _validTill = json['created_at'];
    _method = json['payment_method'];
    _outlet = json['outlet_type'];


  }

  int? _id;
  String? _kidName;
  String? _lastScan;
  String? _subscriptionDate;
  String? _validTill;
  String? _method;
  String? _outlet;

  


  int? get id => _id;
  String? get kidName => _kidName;
  String? get lastScan => _lastScan;
  String? get subscriptionDate => _subscriptionDate;
  String? get validTill => _validTill;
  String? get method => _method;
  String? get outlet => _outlet;



  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['kid_name'] = _kidName;
    map['created_at'] = _lastScan;
    map['updated_at'] = _subscriptionDate;
    map['created_at'] = _validTill;
    map['payment_method'] = _method;
    map['outlet_type'] = _outlet;

    return map;
  }
}
