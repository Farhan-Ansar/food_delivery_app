import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/category_model.dart';
import '../model/product_model.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<CategoryModel>> watchCategories() {
    return _firestore.collection('categories').snapshots().map((snapshot) {
      final categories = snapshot.docs.map((doc) {
        return CategoryModel.fromMap(doc.id, doc.data());
      }).where((category) {
        return category.isActive;
      }).toList();

      categories.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

      return categories;
    });
  }

  Stream<List<ProductModel>> watchProducts() {
    return _firestore.collection('products').snapshots().map((snapshot) {
      final products = snapshot.docs.map((doc) {
        return ProductModel.fromMap(doc.id, doc.data());
      }).toList();

      products.sort((a, b) {
        final aDate = a.createdAt ?? DateTime(2000);
        final bDate = b.createdAt ?? DateTime(2000);
        return bDate.compareTo(aDate);
      });

      return products;
    });
  }

  Future<void> createProduct({
    required String name,
    required String description,
    required double price,
    required double? discountPrice,
    required String imageUrl,
    required String categoryName,
    required String restaurantName,
    required double rating,
    required int reviewsCount,
    required String preparationTime,
    required int calories,
    required List<String> tags,
    required bool isAvailable,
    required bool isFeatured,
    required bool isPopular,
  }) async {
    final categoryId = await _getOrCreateCategory(categoryName);

    await _firestore.collection('products').add({
      'name': name,
      'description': description,
      'price': price,
      'discountPrice': discountPrice,
      'imageUrls': imageUrl.trim().isEmpty ? [] : [imageUrl.trim()],
      'categoryId': categoryId,
      'categoryName': categoryName.trim(),
      'restaurantName': restaurantName.trim(),
      'rating': rating,
      'reviewsCount': reviewsCount,
      'preparationTime': preparationTime.trim(),
      'calories': calories,
      'tags': tags,
      'isAvailable': isAvailable,
      'isFeatured': isFeatured,
      'isPopular': isPopular,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<String> _getOrCreateCategory(String categoryName) async {
    final name = categoryName.trim();
    final nameLower = name.toLowerCase();

    final query = await _firestore
        .collection('categories')
        .where('nameLower', isEqualTo: nameLower)
        .limit(1)
        .get();

    if (query.docs.isNotEmpty) {
      return query.docs.first.id;
    }

    final countSnapshot = await _firestore.collection('categories').count().get();
    final sortOrder = countSnapshot.count ?? 0;

    final doc = await _firestore.collection('categories').add({
      'name': name,
      'nameLower': nameLower,
      'imageUrl': '',
      'sortOrder': sortOrder + 1,
      'isActive': true,
      'createdAt': FieldValue.serverTimestamp(),
    });

    return doc.id;
  }
}