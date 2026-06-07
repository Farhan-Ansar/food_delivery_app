import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? discountPrice;
  final List<String> imageUrls;
  final String categoryId;
  final String categoryName;
  final String restaurantName;
  final double rating;
  final int reviewsCount;
  final String preparationTime;
  final int calories;
  final List<String> tags;
  final bool isAvailable;
  final bool isFeatured;
  final bool isPopular;
  final DateTime? createdAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discountPrice,
    required this.imageUrls,
    required this.categoryId,
    required this.categoryName,
    required this.restaurantName,
    required this.rating,
    required this.reviewsCount,
    required this.preparationTime,
    required this.calories,
    required this.tags,
    required this.isAvailable,
    required this.isFeatured,
    required this.isPopular,
    required this.createdAt,
  });

  factory ProductModel.fromMap(String id, Map<String, dynamic> map) {
    return ProductModel(
      id: id,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      discountPrice: map['discountPrice'] == null
          ? null
          : (map['discountPrice'] ?? 0).toDouble(),
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      categoryId: map['categoryId'] ?? '',
      categoryName: map['categoryName'] ?? '',
      restaurantName: map['restaurantName'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      reviewsCount: map['reviewsCount'] ?? 0,
      preparationTime: map['preparationTime'] ?? '',
      calories: map['calories'] ?? 0,
      tags: List<String>.from(map['tags'] ?? []),
      isAvailable: map['isAvailable'] ?? true,
      isFeatured: map['isFeatured'] ?? false,
      isPopular: map['isPopular'] ?? false,
      createdAt: map['createdAt'] is Timestamp
          ? (map['createdAt'] as Timestamp).toDate()
          : null,
    );
  }

  String get coverImage {
    if (imageUrls.isEmpty) return '';
    return imageUrls.first;
  }

  double get finalPrice {
    if (discountPrice != null && discountPrice! > 0 && discountPrice! < price) {
      return discountPrice!;
    }
    return price;
  }

  bool get hasDiscount {
    return discountPrice != null && discountPrice! > 0 && discountPrice! < price;
  }
}