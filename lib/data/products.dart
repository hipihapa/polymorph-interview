class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final String brand;
  final double rating;
  final double price;
  final int stock;
  final int weight;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.brand,
    required this.rating,
    required this.price,
    required this.stock,
    required this.weight,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? 'Untitled',
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? 'Unknown',
      brand: json['brand'] as String? ?? 'Unknown',
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      stock: json['stock'] as int? ?? 0,
      weight: json['weight'] as int? ?? 0,
    );
  }
}