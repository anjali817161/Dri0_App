import 'package:dri0_app/app/modules/cart/widget/quantity_selector.dart';
import 'package:dri0_app/app/modules/checkout/view/checkout_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_theme.dart';
import '../controller/cart_controller.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  @override
  void initState() {
    super.initState();
    final cart = Get.put(CartController());

    /// Dummy items (testing)
    if (cart.items.isEmpty) {
      cart.addItem(CartItem(
        vendor: "Gold Cleaners",
        service: "Dry Clean - Suit",
        price: 299,
        quantity: 1,
      ));
      cart.addItem(CartItem(
        vendor: "Gold Cleaners",
        service: "Dry Clean - Shirt",
        price: 49,
        quantity: 2,
      ));
      cart.addItem(CartItem(
        vendor: "Premium Wash",
        service: "Car Wash",
        price: 399,
        quantity: 1,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart"),
        centerTitle: true,
      ),

      body: Obx(() {
        if (cart.items.isEmpty) {
          return const Center(child: Text("Your cart is empty"));
        }

        /// Group items by vendor
        final vendorMap = <String, List<CartItem>>{};
        for (var item in cart.items) {
          vendorMap.putIfAbsent(item.vendor, () => []).add(item);
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 140),
          children: [

            /// 🧺 CART ITEMS (VENDOR WISE)
            ...vendorMap.entries.map((entry) {
              return _VendorSection(
                vendor: entry.key,
                items: entry.value,
                cart: cart,
              );
            }).toList(),

            const SizedBox(height: 24),

            /// 💰 PRICE DETAILS
            _PriceSummary(cart: cart),
          ],
        );
      }),

      /// ⬇️ STICKY BOTTOM BAR
      bottomNavigationBar: Obx(() {
        if (cart.items.isEmpty) return const SizedBox();

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.black,
            border: Border(
              top: BorderSide(color: AppColors.gold.withOpacity(.4)),
            ),
          ),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Total Amount",
                      style: TextStyle(color: AppColors.grey)),
                  Text(
                    "₹${cart.totalAmount}",
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Get.to(() => const CheckoutView()),
                child: const Text("Checkout"),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _VendorSection extends StatelessWidget {
  final String vendor;
  final List<CartItem> items;
  final CartController cart;

  const _VendorSection({
    required this.vendor,
    required this.items,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.05),
        border: Border.all(color: AppColors.gold.withOpacity(.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🏪 VENDOR NAME
          Row(
            children: [
              const Icon(Icons.store, size: 22),
              const SizedBox(width: 8),
              Text(
                vendor,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: AppColors.white),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// 🧾 ITEMS
          ...items.map((item) {
            return _CartItemTile(item: item, cart: cart);
          }).toList(),
        ],
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  final CartItem item;
  final CartController cart;

  const _CartItemTile({
    required this.item,
    required this.cart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.06),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// SERVICE + REMOVE
          Row(
            children: [
              Expanded(
                child: Text(
                  item.service,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.white),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 18),
                onPressed: () => cart.remove(item),
              ),
            ],
          ),

          const SizedBox(height: 6),

          /// PRICE + QTY
          Row(
            children: [
              Text("₹${item.price}",
                  style: const TextStyle(color: AppColors.grey)),
              const Spacer(),
              QuantitySelector(
                quantity: item.quantity,
                onAdd: () => cart.increment(item),
                onRemove: () => cart.decrement(item),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "₹${item.total}",
              style: const TextStyle(
                color: AppColors.gold,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceSummary extends StatelessWidget {
  final CartController cart;

  const _PriceSummary({required this.cart});

  @override
  Widget build(BuildContext context) {
    const serviceFee = 20;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.gold.withOpacity(.6)),
      ),
      child: Column(
        children: [
          _row("Subtotal", "₹${cart.totalAmount}"),
          _row("Service Fee", "₹$serviceFee"),
          const Divider(color: AppColors.grey),
          _row(
            "Total",
            "₹${cart.totalAmount + serviceFee}",
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(label,
              style: TextStyle(
                color: AppColors.grey,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              )),
          const Spacer(),
          Text(value,
              style: TextStyle(
                color: isBold ? AppColors.gold : AppColors.white,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              )),
        ],
      ),
    );
  }
}
