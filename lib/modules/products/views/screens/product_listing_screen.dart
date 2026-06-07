import 'package:flutter/material.dart';
import 'package:food_delivery_app/modules/products/views/screens/product_detail_screen.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../auth/controller/auth_controller.dart';
import '../../../cart/controller/cart_controller.dart';
import '../../../cart/view/screen/cart_screen.dart';
import '../../controller/product_controller.dart';
import '../widgets/category_chip_list.dart';
import '../widgets/product_card.dart';
import '../widgets/product_search_field.dart';
import '../widgets/sort_bottom_sheet.dart';
import 'add_product_screen.dart';

class ProductListingPage extends GetView<ProductController> {
   const ProductListingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final cartController = Get.find<CartController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Food Delivery',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: AppColors.textDark,
          ),
        ),
        actions: [
          IconButton(
            onPressed: controller.toggleOnlyAvailable,
            icon: Obx(() {
              return Icon(
                controller.onlyAvailable.value
                    ? Icons.inventory_2_rounded
                    : Icons.inventory_2_outlined,
              );
            }),
          ),
          Obx(() {
            return Stack(
              children: [
                IconButton(
                  onPressed: () {
                    Get.to(() => const CartPage());
                  },
                  icon: const Icon(Icons.shopping_cart_outlined),
                ),
                if (cartController.totalItems > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        cartController.totalItems.toString(),
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }),
          IconButton(
            onPressed: authController.signOut,
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          controller.clearProductForm();
          Get.to(() => const AddProductPage());
        },
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add Product',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'What would you like\nto eat today?',
                style: TextStyle(
                  fontSize: 28,
                  height: 1.12,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textDark,
                ),
              ),
              const SizedBox(height: 16),
              const ProductSearchField(),
              const SizedBox(height: 16),
              const CategoryChipList(),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Food Catalog',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {
                      Get.bottomSheet(const SortBottomSheet());
                    },
                    icon: const Icon(Icons.tune_rounded, size: 18),
                    label: const Text('Sort'),
                  ),
                ],
              ),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (controller.errorMessage.value.isNotEmpty) {
                    return Center(
                      child: Text(
                        controller.errorMessage.value,
                        style: const TextStyle(
                          color: AppColors.error,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    );
                  }

                  if (controller.filteredProducts.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.no_food_rounded,
                            size: 54,
                            color: AppColors.textLight,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'No food items found',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextButton(
                            onPressed: controller.clearFilters,
                            child: const Text('Clear filters'),
                          ),
                        ],
                      ),
                    );
                  }

                  return GridView.builder(
                    padding: const EdgeInsets.only(bottom: 20, top: 4),
                    itemCount: controller.filteredProducts.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.61,
                    ),
                    itemBuilder: (context, index) {
                      final product = controller.filteredProducts[index];

                      return ProductCard(
                        product: product,
                        onTap: () {
                          Get.to(() => ProductDetailPage(product: product));
                        },
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}