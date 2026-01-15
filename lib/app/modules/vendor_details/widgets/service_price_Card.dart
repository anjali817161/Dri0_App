import 'package:dri0_app/app/modules/cart/controller/cart_controller.dart';
import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ServicePriceCard extends StatelessWidget {
  final String name;
  final String price;

  const ServicePriceCard({
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.10),
            Colors.white.withOpacity(0.03),
          ],
        ),
        border: Border.all(color: AppColors.gold.withOpacity(0.6)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: AppColors.white),
            ),
          ),
          Text(
            "₹$price",
            style: const TextStyle(
              color: AppColors.gold,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
  icon: const Icon(Icons.add_circle),
  onPressed: () {
    final cart = Get.put(CartController());

    cart.addItem(
      CartItem(
        vendor: name,
        service: name,
        price: int.parse(price),
      ),
    );

    Get.snackbar(
      "Added to Cart",
      name,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  },
)

        ],
      ),
    );
  }
}
