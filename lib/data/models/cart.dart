class CartItem {
  final String productId;
  final String productName;
  final double price;
  int quantity;
  final String? image;

  CartItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    this.image,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      productId: json['productId'] ?? '',
      productName: json['productName'] ?? '',
      price: _parseDouble(json['price']),
      quantity: json['quantity'] ?? 1,
      image: json['image'],
    );
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0;
    return 0;
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'price': price,
      'quantity': quantity,
      'image': image,
    };
  }

  CartItem copyWith({
    String? productId,
    String? productName,
    double? price,
    int? quantity,
    String? image,
  }) {
    return CartItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      image: image ?? this.image,
    );
  }

  double get total => price * quantity;
}

class Cart {
  final List<CartItem> items;

  Cart({required this.items});

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
  
  double get totalAmount => items.fold(0, (sum, item) => sum + item.total);

  bool get isEmpty => items.isEmpty;
  bool get isNotEmpty => items.isNotEmpty;
}
