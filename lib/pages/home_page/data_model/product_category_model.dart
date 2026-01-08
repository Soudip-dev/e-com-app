class ProductCategoryModel {
  final bool ? status;
  final String ? message;
  final List<CategoryData>? data;
  

  ProductCategoryModel({
    this.status,
    this.message,
    this.data,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) =>
      ProductCategoryModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null
            ? null
            : List<CategoryData>.from(json["data"].map((x) => CategoryData.fromJson(x))),
        
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data == null
            ? null
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };

}


class CategoryData {
  final String ? id;
  final String ? name;
  final String ? status;
  final String ? createdAt;
  final String ? updatedAt;

  CategoryData({
    this.id,
    this.name,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) => CategoryData(
        id: json["id"] ?? '',
        name: json["name"] ?? '',
        status: json["status"] ?? '',
        createdAt: json["created_at"] ?? '',
        updatedAt: json["updated_at"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "status": status,
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}