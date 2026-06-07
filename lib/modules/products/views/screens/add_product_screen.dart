import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../controller/product_controller.dart';

class AddProductPage extends GetView<ProductController> {
  const AddProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          'Add Product',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: AppColors.textDark,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            _field(
              controller: controller.productNameController,
              label: 'Product Name',
              icon: Icons.fastfood_rounded,
            ),
            _field(
              controller: controller.productDescriptionController,
              label: 'Description',
              icon: Icons.description_rounded,
              maxLines: 3,
            ),
            _field(
              controller: controller.productPriceController,
              label: 'Price',
              icon: Icons.attach_money_rounded,
              keyboardType: TextInputType.number,
            ),
            _field(
              controller: controller.productDiscountPriceController,
              label: 'Discount Price',
              icon: Icons.local_offer_rounded,
              keyboardType: TextInputType.number,
            ),
            _field(
              controller: controller.productImageUrlController,
              label: 'Image URL',
              icon: Icons.image_rounded,
            ),
            _field(
              controller: controller.productCategoryController,
              label: 'Category',
              icon: Icons.category_rounded,
            ),
            _field(
              controller: controller.productRestaurantController,
              label: 'Restaurant Name',
              icon: Icons.storefront_rounded,
            ),
            _field(
              controller: controller.productPrepTimeController,
              label: 'Preparation Time',
              icon: Icons.schedule_rounded,
              hint: '20-25 min',
            ),
            _field(
              controller: controller.productRatingController,
              label: 'Rating',
              icon: Icons.star_rounded,
              keyboardType: TextInputType.number,
            ),
            _field(
              controller: controller.productReviewsController,
              label: 'Reviews Count',
              icon: Icons.reviews_rounded,
              keyboardType: TextInputType.number,
            ),
            _field(
              controller: controller.productCaloriesController,
              label: 'Calories',
              icon: Icons.local_fire_department_rounded,
              keyboardType: TextInputType.number,
            ),
            _field(
              controller: controller.productTagsController,
              label: 'Tags',
              icon: Icons.sell_rounded,
              hint: 'Spicy, Popular, Cheesy',
            ),
            const SizedBox(height: 8),
            Obx(() {
              return _switchTile(
                title: 'Available',
                value: controller.formIsAvailable.value,
                onChanged: (value) {
                  controller.formIsAvailable.value = value;
                },
              );
            }),
            Obx(() {
              return _switchTile(
                title: 'Featured',
                value: controller.formIsFeatured.value,
                onChanged: (value) {
                  controller.formIsFeatured.value = value;
                },
              );
            }),
            Obx(() {
              return _switchTile(
                title: 'Popular',
                value: controller.formIsPopular.value,
                onChanged: (value) {
                  controller.formIsPopular.value = value;
                },
              );
            }),
            const SizedBox(height: 20),
            Obx(() {
              return SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: controller.isSubmitting.value
                      ? null
                      : controller.addProduct,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: controller.isSubmitting.value
                      ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.white,
                    ),
                  )
                      : const Text(
                    'Add Product',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: AppColors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _switchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: SwitchListTile(
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
          ),
        ),
        value: value,
        activeColor: AppColors.primary,
        onChanged: onChanged,
      ),
    );
  }
}