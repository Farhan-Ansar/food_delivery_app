import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../controller/cart_controller.dart';

class CartSummaryCard extends GetView<CartController> {
  const CartSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final deliveryFee = controller.hasItems ? 2.50 : 0.0;
      final total = controller.subtotal + deliveryFee;

      return Container(
        padding: const EdgeInsets.all(18),
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _row('Items', controller.totalItems.toString()),
              const SizedBox(height: 10),
              _row('Subtotal', '\$${controller.subtotal.toStringAsFixed(2)}'),
              const SizedBox(height: 10),
              _row('Delivery Fee', '\$${deliveryFee.toStringAsFixed(2)}'),
              const Divider(height: 26),
              _row(
                'Total',
                '\$${total.toStringAsFixed(2)}',
                isTotal: true,
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 56,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.hasItems ? () {} : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    disabledBackgroundColor: AppColors.textLight.withOpacity(0.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Text(
                    'Proceed to Checkout',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _row(String title, String value, {bool isTotal = false}) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 17 : 14,
            fontWeight: isTotal ? FontWeight.w900 : FontWeight.w700,
            color: isTotal ? AppColors.textDark : AppColors.textLight,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 20 : 15,
            fontWeight: FontWeight.w900,
            color: isTotal ? AppColors.primary : AppColors.textDark,
          ),
        ),
      ],
    );
  }
}