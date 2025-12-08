import 'package:cloud_firestore/cloud_firestore.dart';

class Menu {
  final String id;
  final String name;
  final String category;
  final String? subcategory;
  final double price;
  final double? oldPrice;
  final String currency;
  final String description;
  final List<String> images;
  final String primaryImage;
  final int stock;
  final bool isActive;
  final bool isFeatured;
  final bool isOnSale;
  final double rating;
  final int reviewCount;
  final List<String> tags;
  final Map<String, dynamic> details;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isFavorite;

  const Menu({
    required this.id,
    required this.name,
    required this.category,
    this.subcategory,
    required this.price,
    this.oldPrice,
    this.currency = 'Rp',
    required this.images,
    required this.primaryImage,
    required this.description,
    this.stock = 0,
    this.isActive = true,
    this.isFeatured = false,
    this.isOnSale = false,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.tags = const [],
    this.details = const {},
    this.createdAt,
    this.updatedAt,
    this.isFavorite = false,
  });

  factory Menu.fromFirestore(Map<String, dynamic> data, String id) {
    return Menu(
      id: id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      subcategory: data['subcategory'] ?? '',
      price: (data['price'] ?? 0.0).toDouble(),
      oldPrice: (data['oldPrice'])?.toDouble(),
      currency: data['currency'] ?? 'Rp',
      images: List<String>.from(data['images'] ?? []),
      primaryImage: data['primaryImage'] ?? (data['images']?[0] ?? ''),
      description: data['description'] ?? '',
      stock: data['stock'] ?? 0,
      isActive: data['isActive'] ?? true,
      isFeatured: data['isFeatured'] ?? false,
      isOnSale: data['isOnSale'] ?? true,
      rating: (data['rating'] ?? 0.0).toDouble(),
      reviewCount: data['reviewCount'] ?? 0,
      tags: List<String>.from(data['tags'] ?? []),
      details: Map<String, dynamic>.from(data['details'] ?? {}),
      createdAt: data['createdAt']?.toDate(),
      updatedAt: data['updatedAt']?.toDate(),
      isFavorite: data['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'category': category,
      'subcategory': subcategory,
      'price': price,
      'oldPrice': oldPrice,
      'currency': currency,
      'images': images,
      'primaryImage': primaryImage,
      'description': description,
      'stock': stock,
      'isActive': isActive,
      'isFeatured': isFeatured,
      'isOnSale': isOnSale,
      'rating': rating,
      'reviewCount': reviewCount,
      'tags': tags,
      'details': details,
      'isFavorite': isFavorite,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  String get imageUrl => primaryImage;

  bool get hasDiscount => oldPrice != null && oldPrice! > price;

  int get discountPercentage {
    if (!hasDiscount) return 0;
    return ((oldPrice! - price) / oldPrice! * 100).round();
  }

  bool get isInStock => stock > 0;

  Menu copyWith({
    bool? isFavorite,
  }) {
    return Menu(
      id: id,
      name: name,
      category: category,
      subcategory: subcategory,
      price: price,
      oldPrice: oldPrice,
      currency: currency,
      images: images,
      primaryImage: primaryImage,
      description: description,
      stock: stock,
      isActive: isActive,
      isFeatured: isFeatured,
      isOnSale: isOnSale,
      rating: rating,
      reviewCount: reviewCount,
      tags: tags,
      details: details,
      createdAt: createdAt,
      updatedAt: updatedAt,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
