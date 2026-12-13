class ProductModel {
  String id;
  String name;
  double price;
  String desc;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.desc,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': this.id,
      'name': this.name,
      'price': this.price,
      'desc': this.desc,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      name: map['name'] as String,
      price: map['price'] as double,
      desc: map['desc'] as String,
    );
  }
}