class ProfileDataModel {

  bool ? status;
  String ? message;
  ProfileData ? data;

  ProfileDataModel({this.status, this.message, this.data});

  factory ProfileDataModel.fromJson(Map<String, dynamic> json) =>
      ProfileDataModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] != null ? ProfileData.fromJson(json['data']) : null,
      );


  }


  class ProfileData {
    dynamic id;
    String ? name;
    String ? email;
    String ? mobileNo;
    String ? password;
    String ? profileImage;
    String ? status;
    String ? createdAt;
    String ? updatedAt;

    ProfileData({
      this.id,
      this.name,
      this.email,
      this.mobileNo,      
      this.password,
      this.profileImage,
      this.status,
      this.createdAt,
      this.updatedAt,
    });

    factory ProfileData.fromJson(Map<String, dynamic> json) => ProfileData(
          id: json['id'],
          name: json['name'],
          email: json['email'],
          mobileNo: json['mobile_number'],
          password: json['password'],
          profileImage: json['image'],
          status: json['status'],
          createdAt: json['created_at'],
          updatedAt: json['updated_at'],
        );
  }