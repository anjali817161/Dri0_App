import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

class VendorOrderDetailView extends StatelessWidget {
  final Map<String, dynamic> order;

  const VendorOrderDetailView({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(order["orderId"]?.toString() ?? "Order Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            _info("Customer", order["user"]?.toString() ?? "N/A"),
            _info("Pickup Time", order["pickup"]?.toString() ?? "N/A"),
            _info("Address", order["address"]?.toString() ?? "N/A"),

            const SizedBox(height: 20),

            const Text("Services",
                style: TextStyle(
                    color: AppColors.gold,
                    fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            const Text("• Dry Clean - Suit\n• Laundry - 2kg"),

            const Spacer(),

            ElevatedButton(
              onPressed: () {},
              child: const Text("Mark as Picked"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Text("$label: ",
              style: const TextStyle(color: AppColors.grey)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
