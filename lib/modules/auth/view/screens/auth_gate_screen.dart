import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../products/views/screens/product_listing_screen.dart';
import '../../controller/auth_controller.dart';
import 'login_screen.dart';

class AuthGatePage extends GetView<AuthController> {
  const AuthGatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.isAuthReady.value) {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      }

      if (controller.firebaseUser.value == null) {
        return const LoginPage();
      }

      return const ProductListingPage();
    });
  }
}