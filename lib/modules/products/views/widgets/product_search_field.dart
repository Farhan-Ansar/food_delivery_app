import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../controller/product_controller.dart';

class ProductSearchField extends GetView<ProductController> {
  const ProductSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: controller.changeSearch,
      decoration: InputDecoration(
        hintText: 'Search food, restaurant, category...',
        prefixIcon: const Icon(Icons.search_rounded),
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}