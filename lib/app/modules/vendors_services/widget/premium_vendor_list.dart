import 'package:dri0_app/app/modules/vendor_details/view/vendor_details_view.dart';
import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class VendorListCard extends StatelessWidget {
  final String name;
  final String rating;
  final String distance;
  final String price;
  final bool isOpen;

  const VendorListCard({
    required this.name,
    required this.rating,
    required this.distance,
    required this.price,
    required this.isOpen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.15),
            Colors.white.withOpacity(0.05),
          ],
        ),
        border: Border(bottom: BorderSide(color: AppColors.gold.withOpacity(0.8), width: 2)),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 🔝 HEADER
          Row(
            children: [
              const Icon(Icons.store, size: 30),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  name,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(color: AppColors.white),
                ),
              ),
              _StatusBadge(isOpen: isOpen),
            ],
          ),

          const SizedBox(height: 12),

          /// 📊 DETAILS
          Row(
            children: [
              _Info(Icons.star, rating),
              _Info(Icons.location_on, distance),
              _Info(Icons.currency_rupee, price),
            ],
          ),

          const SizedBox(height: 14),

          /// 👉 ACTION
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: isOpen ? () {
                Get.to(() => VendorDetailView(vendorName: name));

              } : null,
              child: const Text("View Details"),
            ),
          ),
        ],
      ),
    );
  }
}


class _StatusBadge extends StatelessWidget {
  final bool isOpen;

  const _StatusBadge({required this.isOpen});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isOpen ? Colors.green : Colors.red,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        isOpen ? "OPEN" : "CLOSED",
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}


class _Info extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Info(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: Row(
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 4),
          Text(text),
        ],
      ),
    );
  }
}
