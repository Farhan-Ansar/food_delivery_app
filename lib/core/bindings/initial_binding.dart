import 'package:get/get.dart';
import '../../modules/auth/controller/auth_controller.dart';
import '../../modules/auth/service/auth_service.dart';
import '../../modules/cart/controller/cart_controller.dart';
import '../../modules/cart/service/cart_service.dart';
import '../../modules/products/controller/product_controller.dart';
import '../../modules/products/service/product_service.dart';



class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthService(), permanent: true);
    Get.put(AuthController(Get.find<AuthService>()), permanent: true);

    Get.put(ProductService(), permanent: true);
    Get.put(ProductController(Get.find<ProductService>()), permanent: true);

    Get.put(CartService(), permanent: true);
    Get.put(CartController(Get.find<CartService>()), permanent: true);
  }
}