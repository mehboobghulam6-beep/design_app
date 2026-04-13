class Product {
  final int id;
  final String image;
  final String title;

  Product({required this.id, required this.title, required this.image});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(id: json['id'], title: json['title'], image: json['image']);
  }
}
