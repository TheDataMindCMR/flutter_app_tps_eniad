class Product {
  final String name;
  final String price;
  final String imagePath;
  final String desc;

  Product({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.desc,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] as String,
      price: json['price'].toString(),
      imagePath: json['imagePath'] as String,
      desc: json['desc'] as String,
    );
  }
}
