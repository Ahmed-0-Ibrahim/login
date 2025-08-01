class ProfileModle {
  int? id;
  String? name;
  String? phone;
  int? zoinId;
  Address? address;

  // ProfileModle({this.address,this.id,this.name,})
  ProfileModle.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phone = json['phone'];
    zoinId = json['zoinId'];
    address = Address.fromJson(json['address']);
  }
}

class Address {
  int? id;
  String? name;
  String? address;
  String? region;
  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    region = json['region'];
  }
  toJson(Address address) {
    Map<String, dynamic> data = {
      'id': address.id,
      'name': address.name,
      'address': address.address,
      'region': address.region,
    };
    return data;
  }
}
