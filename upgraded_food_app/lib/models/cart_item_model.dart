class CartItem {
  final String id;
  final String name;
  final String image;
  final double price;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.quantity = 1,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'image': image,
        'price': price,
        'quantity': quantity,
      };

  factory CartItem.fromMap(Map<String, dynamic> map) => CartItem(
        id: map['id'] as String,
        name: map['name'] as String,
        image: map['image'] as String,
        price: (map['price'] as num).toDouble(),
        quantity: map['quantity'] as int? ?? 1,
      );

  double get totalPrice => price * quantity;
}
