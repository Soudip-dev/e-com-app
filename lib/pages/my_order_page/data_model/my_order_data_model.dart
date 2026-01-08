class MyOrderDataModel {
  bool? status;
  String? message;
  List<MyOrderData>? orders;

  MyOrderDataModel({this.status, this.message, this.orders});

  factory MyOrderDataModel.fromJson(Map<String, dynamic> json) =>
      MyOrderDataModel(
        status: json['status'],
        message: json['message'],
        orders: json['orders'] != null
            ? List<MyOrderData>.from(
                json['orders'].map((x) => MyOrderData.fromJson(x)))
            : null,
      );
}

class MyOrderData {
  dynamic id;
  dynamic totalAmount;
  dynamic orderNumber;
  String? status;
  String? createdAt;
  List<ProductModel> product;
  

  MyOrderData({
    this.id,
    
    this.totalAmount,
    this.orderNumber,
    this.status,
    this.createdAt,
    required this.product,
  });

  factory MyOrderData.fromJson(Map<String, dynamic> json) => MyOrderData(
        id: json['id'],
        totalAmount: json['total_amount'],
        orderNumber: json['order_number'],
        status: json['status'],
        createdAt: json['created_at'],
        product: json['product'] != null
            ? List<ProductModel>.from(
                json['product'].map((x) => ProductModel.fromJson(x)))
            : [],
      );

}

class ProductModel {
  dynamic id;
  String? name;
  dynamic quantity;
  String? price;
  String? image;

  ProductModel({
    this.id,
    this.name,
    this.price,
    this.image,
    this.quantity,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: json['id'],
        name: json['name'],
        price: json['price'],
        image: json['image'],
        quantity: json['quantity'],
      );
}