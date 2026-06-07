import 'package:cloud_firestore/cloud_firestore.dart';

class CartItemModel {
  final String id;
  final String productId;
  final String name;
  final String imageUrl;
  final String restaurantName;
  final String categoryName;
  final double unitPrice;
  final double originalPrice;
  final int quantity;
  final bool isAvailable;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.restaurantName,
    required this.categoryName,
    required this.unitPrice,
    required this.originalPrice,
    required this.quantity,
    required this.isAvailable,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CartItemModel.fromMap(String id, Map<String, dynamic> map) {
    return CartItemModel(
      id: id,
      productId: map['productId'] ?? '',
      name: map['name'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      restaurantName: map['restaurantName'] ?? '',
      categoryName: map['categoryName'] ?? '',
      unitPrice: (map['unitPrice'] ?? 0).toDouble(),
      originalPrice: (map['originalPrice'] ?? 0).toDouble(),
      quantity: map['quantity'] ?? 1,
      isAvailable: map['isAvailable'] ?? true,
      createdAt: map['createdAt'] is Timestamp
          ? (map['createdAt'] as Timestamp).toDate()
          : null,
      updatedAt: map['updatedAt'] is Timestamp
          ? (map['updatedAt'] as Timestamp).toDate()
          : null,
    );
  }

  double get subtotal {
    return unitPrice * quantity;
  }

  bool get hasDiscount {
    return originalPrice > unitPrice;
  }
}