class Product {
  final String productId;
  final String productName;
  final String? categoryName;
  final double originalPrice;
  final double finalPrice;
  final String? mainImage;
  final String? description;
  final String? material;
  final double? discount;
  final int? stockQuantity;
  final String? status;
  final int? categoryId;
  final List<String>? images;
  final Category? category;

  Product({
    required this.productId,
    required this.productName,
    this.categoryName,
    required this.originalPrice,
    required this.finalPrice,
    this.mainImage,
    this.description,
    this.material,
    this.discount,
    this.stockQuantity,
    this.status,
    this.categoryId,
    this.images,
    this.category,
  });

  String get fullMainImageUrl {
    if (mainImage == null || mainImage!.isEmpty) return '';
    // If already has http/https, return as is
    if (mainImage!.startsWith('http://') || mainImage!.startsWith('https://')) {
      return mainImage!;
    }
    // Add API Gateway base URL for relative paths
    return 'http://10.0.2.2:5212$mainImage';
  }

  List<String>? get fullImageUrls {
    if (images == null || images!.isEmpty) return null;
    return images!.map((img) {
      if (img.isEmpty) return '';
      if (img.startsWith('http://') || img.startsWith('https://')) {
        return img;
      }
      return 'http://10.0.2.2:5212$img';
    }).toList();
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      productId: json['productID'] ?? json['productId'] ?? '',
      productName: json['productName'] ?? '',
      categoryName: json['categoryName'],
      originalPrice: _parseDouble(json['originalPrice'] ?? json['price']),
      finalPrice: _parseDouble(json['finalPrice'] ?? json['price']),
      // Handle case sensitivity: MainImage (backend) -> mainImage (flutter)
      mainImage: json['mainImage'] ?? json['MainImage'],
      description: json['description'],
      material: json['material'],
      discount: _parseDoubleNullable(json['discount']),
      stockQuantity: json['stockQuantity'],
      status: json['status'],
      categoryId: json['categoryID'] ?? json['categoryId'],
      images: json['images'] != null
          ? List<String>.from(json['images'])
          : null,
      category: json['category'] != null
          ? Category.fromJson(json['category'])
          : null,
    );
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0;
    return 0;
  }

  static double? _parseDoubleNullable(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'categoryName': categoryName,
      'originalPrice': originalPrice,
      'finalPrice': finalPrice,
      'mainImage': mainImage,
      'description': description,
      'material': material,
      'discount': discount,
      'stockQuantity': stockQuantity,
      'status': status,
      'categoryId': categoryId,
      'images': images,
    };
  }

  bool get hasDiscount => discount != null && discount! > 0;
  
  double get displayPrice => finalPrice;
  double get displayOriginalPrice => originalPrice;
}

class Category {
  final int categoryId;
  final String categoryName;

  Category({
    required this.categoryId,
    required this.categoryName,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      categoryId: json['categoryID'] ?? json['categoryId'] ?? 0,
      categoryName: json['categoryName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'categoryName': categoryName,
    };
  }
}
