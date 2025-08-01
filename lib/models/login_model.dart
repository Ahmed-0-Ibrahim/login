class LoginModel {
  String? token;
  String? phone;
  String? name;
  String? status;
  String? userType;

  LoginModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    phone = json['phone'];
    name = json['name'];
    status = json['status'];
    userType = json['user_type'];
  }
}
