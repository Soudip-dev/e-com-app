class ProductListModel {
  bool ? status;
  String ? message;
  List<ProductData>? data;

  ProductListModel({
    this.status,
    this.message,
    this.data,
  });
  factory ProductListModel.fromJson(Map<String, dynamic> json) =>
      ProductListModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? null
            : List<ProductData>.from(json["data"].map((x) => ProductData.fromJson(x))),
      );
  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data == null
            ? null
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}


class ProductData {
  dynamic  id;
  String ? name;  
  String ? price;  
  String ? image;
  dynamic  categoryId;
  dynamic  status;
  String ? createdAt;
  String ? updatedAt;

  ProductData({
    this.id,
    this.name,
    this.price,
    this.image,
    this.status,
    this.categoryId,
    this.createdAt,
    this.updatedAt,

  });

  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
        id: json["id"],
        name: json["name"],
        price: json["price"],
        image: json["image"],
        status: json["status"],
        categoryId: json["category_id"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price,
        "status": status,
        "image": image,
        "category_id": categoryId,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}