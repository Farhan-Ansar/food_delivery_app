import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../controller/product_controller.dart';

class SortBottomSheet extends GetView<ProductController> {
  const SortBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final options = {
      'recommended': 'Recommended',
      'price_low': 'Price: Low to High',
      'price_high': 'Price: High to Low',
      'rating': 'Top Rated',
      'newest': 'Newest',
    };

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      child: Obx(() {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Sort Products',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 16),
            ...options.entries.map((entry) {
              final isSelected = controller.selectedSort.value == entry.key;

              return ListTile(
                onTap: () {
                  controller.changeSort(entry.key);
                  Get.back();
                },
                title: Text(
                  entry.value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                trailing: isSelected
                    ? const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.primary,
                )
                    : null,
              );
            }),
          ],
        );
      }),
    );
  }
}