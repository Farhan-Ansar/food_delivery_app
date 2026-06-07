import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../products/model/product_model.dart';
import '../model/cart_item_model.dart';
import '../service/cart_service.dart';

class CartController extends GetxController {
  final CartService _cartService;

  CartController(this._cartService);

  final RxList<CartItemModel> cartItems = <CartItemModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isProcessing = false.obs;
  final RxString errorMessage = ''.obs;

  StreamSubscription<List<CartItemModel>>? _cartSubscription;
  StreamSubscription<User?>? _authSubscription;

  String? _uid;

  @override
  void onInit() {
    super.onInit();

    _authSubscription = FirebaseAuth.instance.authStateChanges().listen((user) {
      _cartSubscription?.cancel();

      if (user == null) {
        _uid = null;
        cartItems.clear();
        isLoading.value = false;
        return;
      }

      _uid = user.uid;
      watchCart(user.uid);
    });
  }

  void watchCart(String uid) {
    isLoading.value = true;
    errorMessage.value = '';

    _cartSubscription = _cartService.watchCartItems(uid).listen(
          (items) {
        cartItems.assignAll(items);
        isLoading.value = false;
      },
      onError: (_) {
        errorMessage.value = 'Cart could not be loaded.';
        isLoading.value = false;
      },
    );
  }

  Future<void> addProduct(ProductModel product) async {
    if (_uid == null) {
      Get.snackbar('Login Required', 'Please login to add items to cart');
      return;
    }

    try {
      isProcessing.value = true;

      await _cartService.addToCart(
        uid: _uid!,
        product: product,
      );

      Get.snackbar('Added', '${product.name} added to cart');
    } catch (_) {
      Get.snackbar('Error', 'Product could not be added to cart');
    } finally {
      isProcessing.value = false;
    }
  }

  Future<void> increaseQuantity(String productId) async {
    if (_uid == null) return;

    try {
      await _cartService.increaseQuantity(
        uid: _uid!,
        productId: productId,
      );
    } catch (_) {
      Get.snackbar('Error', 'Quantity could not be updated');
    }
  }

  Future<void> decreaseQuantity(String productId) async {
    if (_uid == null) return;

    try {
      await _cartService.decreaseQuantity(
        uid: _uid!,
        productId: productId,
      );
    } catch (_) {
      Get.snackbar('Error', 'Quantity could not be updated');
    }
  }

  Future<void> removeItem(String productId) async {
    if (_uid == null) return;

    try {
      await _cartService.removeItem(
        uid: _uid!,
        productId: productId,
      );

      Get.snackbar('Removed', 'Item removed from cart');
    } catch (_) {
      Get.snackbar('Error', 'Item could not be removed');
    }
  }

  Future<void> clearCart() async {
    if (_uid == null || cartItems.isEmpty) return;

    try {
      isProcessing.value = true;
      await _cartService.clearCart(_uid!);
      Get.snackbar('Cleared', 'Cart cleared successfully');
    } catch (_) {
      Get.snackbar('Error', 'Cart could not be cleared');
    } finally {
      isProcessing.value = false;
    }
  }

  int get totalItems {
    return cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  double get subtotal {
    return cartItems.fold(0, (sum, item) => sum + item.subtotal);
  }

  bool get hasItems {
    return cartItems.isNotEmpty;
  }

  @override
  void onClose() {
    _cartSubscription?.cancel();
    _authSubscription?.cancel();
    super.onClose();
  }
}