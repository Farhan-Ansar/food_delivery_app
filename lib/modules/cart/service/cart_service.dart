import 'package:cloud_firestore/cloud_firestore.dart';

import '../../products/model/product_model.dart';
import '../model/cart_item_model.dart';

class CartService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> cartRef(String uid) {
    return _firestore.collection('users').doc(uid).collection('cart');
  }

  Stream<List<CartItemModel>> watchCartItems(String uid) {
    return cartRef(uid).snapshots().map((snapshot) {
      final items = snapshot.docs.map((doc) {
        return CartItemModel.fromMap(doc.id, doc.data());
      }).toList();

      items.sort((a, b) {
        final aDate = a.createdAt ?? DateTime(2000);
        final bDate = b.createdAt ?? DateTime(2000);
        return bDate.compareTo(aDate);
      });

      return items;
    });
  }

  Future<void> addToCart({
    required String uid,
    required ProductModel product,
  }) async {
    if (!product.isAvailable) {
      throw Exception('Product unavailable');
    }

    final docRef = cartRef(uid).doc(product.id);
    final doc = await docRef.get();

    if (doc.exists) {
      final currentQuantity = doc.data()?['quantity'] ?? 1;

      await docRef.update({
        'quantity': currentQuantity + 1,
        'unitPrice': product.finalPrice,
        'originalPrice': product.price,
        'isAvailable': product.isAvailable,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      return;
    }

    await docRef.set({
      'productId': product.id,
      'name': product.name,
      'imageUrl': product.coverImage,
      'restaurantName': product.restaurantName,
      'categoryName': product.categoryName,
      'unitPrice': product.finalPrice,
      'originalPrice': product.price,
      'quantity': 1,
      'isAvailable': product.isAvailable,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> increaseQuantity({
    required String uid,
    required String productId,
  }) async {
    final docRef = cartRef(uid).doc(productId);
    final doc = await docRef.get();

    if (!doc.exists) return;

    final currentQuantity = doc.data()?['quantity'] ?? 1;

    await docRef.update({
      'quantity': currentQuantity + 1,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> decreaseQuantity({
    required String uid,
    required String productId,
  }) async {
    final docRef = cartRef(uid).doc(productId);
    final doc = await docRef.get();

    if (!doc.exists) return;

    final currentQuantity = doc.data()?['quantity'] ?? 1;

    if (currentQuantity <= 1) {
      await docRef.delete();
      return;
    }

    await docRef.update({
      'quantity': currentQuantity - 1,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeItem({
    required String uid,
    required String productId,
  }) async {
    await cartRef(uid).doc(productId).delete();
  }

  Future<void> clearCart(String uid) async {
    final snapshot = await cartRef(uid).get();
    final batch = _firestore.batch();

    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }
}