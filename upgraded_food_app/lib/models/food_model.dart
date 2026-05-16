class FoodModel {
  final String id;
  final String name;
  final String image;
  final String category;
  final String instructions;
  final double price;

  const FoodModel({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.instructions,
    required this.price,
  });

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    final idStr = json['idMeal'] as String? ?? '0';
    return FoodModel(
      id: idStr,
      name: json['strMeal'] as String? ?? 'Unknown',
      image: json['strMealThumb'] as String? ?? '',
      category: json['strCategory'] as String? ?? 'General',
      instructions: json['strInstructions'] as String? ?? '',
      price: (10 + (idStr.hashCode.abs() % 90)).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'category': category,
      'price': price,
    };
  }

  factory FoodModel.fromMap(Map<String, dynamic> map) {
    return FoodModel(
      id: map['id'] as String,
      name: map['name'] as String,
      image: map['image'] as String,
      category: map['category'] as String? ?? 'General',
      instructions: '',
      price: (map['price'] as num).toDouble(),
    );
  }
}
