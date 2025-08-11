class FoodModel {
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  FoodModel({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
    );
  }



}
