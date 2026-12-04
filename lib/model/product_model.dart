class ProductModel {
  String id;
  String productName;
  String description;
  String discount;

  ProductModel({
  required this.id,
  required this.productName,
  required this.description,
  required this.discount,
  });

  Map<String, dynamic> toMap() {
  return {
  'id': this.id,
  'productName': this.productName,
  'description': this.description,
  'discount': this.discount,
  };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
  return ProductModel(
  id: map['id'] as String,
  productName: map['productName'] as String,
  description: map['description'] as String,
  discount: map['discount'] as String,
  );
  }
}
