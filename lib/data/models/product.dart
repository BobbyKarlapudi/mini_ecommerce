class Product {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final double price;

  Product({required this.id, required this.title, required this.description, required this.imageUrl, required this.price});

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as int,
        title: (json['title'] ?? '').toString(),
        description: (json['description'] ?? '').toString(),
        imageUrl: (json['image'] ?? '').toString(),
        price: double.tryParse(json['price'].toString()) ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'image': imageUrl,
        'price': price,
      };
}
