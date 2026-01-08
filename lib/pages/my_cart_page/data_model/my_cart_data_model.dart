class MyCartDataModel {
  bool ? status;
  String ? message;
  List<MyCartData> ? data;

  MyCartDataModel({this.status, this.message, this.data});

  factory MyCartDataModel.fromJson(Map<String, dynamic> json) =>
      MyCartDataModel(
        status: json['status'],
        message: json['message'],
        data: json['data'] != null
            ? List<MyCartData>.from(
                json['data'].map((x) => MyCartData.fromJson(x)))
            : [],
      );
}


class MyCartData {
  dynamic id;
  
  dynamic productId;
  String ? name;
  String ? price;
  int ? quantity;
  String ? image;

  MyCartData({
    this.id,
    this.productId,
    this.name,
    this.price,
    this.quantity,
    this.image,
  });

  factory MyCartData.fromJson(Map<String, dynamic> json) => MyCartData(
        id: json['id'],
        productId: json['product_id'],
        name: json['name'],
        price: json['price'],
        quantity: json['quantity'],
        image: json['image'],
      );
}