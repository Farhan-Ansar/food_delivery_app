import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../controller/product_controller.dart';

class CategoryChipList extends GetView<ProductController> {
  const CategoryChipList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SizedBox(
        height: 46,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: controller.categories.length + 1,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (context, index) {
            final isAll = index == 0;
            final categoryId = isAll ? 'all' : controller.categories[index - 1].id;
            final title = isAll ? 'All' : controller.categories[index - 1].name;
            final isSelected = controller.selectedCategoryId.value == categoryId;

            return GestureDetector(
              onTap: () => controller.changeCategory(categoryId),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 18),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : const Color(0xffE8DED2),
                  ),
                ),
                child: Text(
                  title,
                  style: TextStyle(
                    color: isSelected ? AppColors.white : AppColors.textDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }
}