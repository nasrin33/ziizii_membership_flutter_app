class OutletListModel {
  OutletListModel({
    int? id,
    String? title,
    String? address,
    String? status,
    String? createdAt,
    String? updatedAt,

  }) {
    _id = id;
    _title = title;
    _address = address;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;

  }

  OutletListModel.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _address = json['address'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];

  }

  int? _id;
  String? _title;
  String? _address;
  String? _status;
  String? _createdAt;
  String? _updatedAt;


  int? get id => _id;
  String? get title => _title;
  String? get address => _address;
  String? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['address'] = _address;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;

    return map;
  }
}
