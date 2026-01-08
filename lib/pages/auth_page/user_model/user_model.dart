class UserModel {
  final String ? name;
  final String ? mobileNo;
  final String ? email;
  final String ? password;

  UserModel({
    this.name,
    this.mobileNo,
    this.email,
    this.password,
  });
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      mobileNo: json['mobile_number'],
      email: json['email'],
      password: json['password'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'mobile_number': mobileNo,
      'email': email,
      'password': password,
    };
  }
}