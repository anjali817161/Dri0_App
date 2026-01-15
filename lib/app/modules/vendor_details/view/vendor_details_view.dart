import 'dart:ui';
import 'package:dri0_app/app/modules/cart/view/cart_view.dart';
import 'package:dri0_app/app/modules/vendor_details/controller/vendor_details_controller.dart';
import 'package:dri0_app/app/modules/vendor_details/widgets/service_price_Card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_theme.dart';

class VendorDetailView extends StatelessWidget {
  final String vendorName;

  const VendorDetailView({
    super.key,
    required this.vendorName,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(VendorDetailController(vendorName));

    return Scaffold(
      body: Stack(
        children: [

          /// 🔝 HEADER BACKGROUND
          Container(
            height: 260,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.gold,
                  AppColors.darkGold,
                ],
              ),
            ),
          ),

          /// 🔙 BACK BUTTON
          SafeArea(
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Get.back(),
            ),
          ),

          /// 📄 CONTENT
          DraggableScrollableSheet(
            initialChildSize: 0.78,
            minChildSize: 0.78,
            maxChildSize: 0.95,
            builder: (_, scrollController) {
              return Container(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 110),
                decoration: const BoxDecoration(
                  color: AppColors.black,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// 🏪 VENDOR HEADER
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 32,
                            backgroundColor: AppColors.gold,
                            child: const Icon(Icons.store,
                                color: Colors.black, size: 34),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  vendorName,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge,
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: const [
                                    Icon(Icons.star, size: 16),
                                    SizedBox(width: 4),
                                    Text("4.8 • 1.2 km"),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          _StatusBadge(isOpen: true),
                        ],
                      ),

                      const SizedBox(height: 20),

                      /// 📍 INFO
                      _InfoRow(
                        icon: Icons.location_on,
                        text:
                            "Sector 18, Noida • Open 9:00 AM – 9:00 PM",
                      ),

                      const SizedBox(height: 26),

                      /// 🧺 SERVICE TABS
                      SizedBox(
                        height: 44,
                        child: GetX<VendorDetailController>(
                          builder: (controller) {
                            final selectedIndex = controller.selectedTab.value;
                            return ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: controller.tabs.length,
                              itemBuilder: (_, i) {
                                final isSelected = selectedIndex == i;
                                return GestureDetector(
                                  onTap: () => controller.changeTab(i),
                                  child: Container(
                                    margin:
                                        const EdgeInsets.only(right: 12),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 18, vertical: 10),
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(20),
                                      gradient: isSelected
                                          ? const LinearGradient(
                                              colors: [
                                                AppColors.gold,
                                                AppColors.darkGold,
                                              ],
                                            )
                                          : null,
                                      border: Border.all(
                                          color:
                                              AppColors.gold.withOpacity(
                                                  0.6)),
                                    ),
                                    child: Text(
                                      controller.tabs[i],
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.black
                                            : AppColors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// 💰 SERVICE PRICE LIST
                      Obx(
                        () {
                          final key = controller
                              .tabs[controller.selectedTab.value];
                          final items =
                              controller.services[key] ?? [];

                          return Column(
                            children: items.map((e) {
                              return ServicePriceCard(
                                name: e["name"].toString(),
                                price: e["price"].toString(),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          /// 🛒 BOTTOM ACTION BAR
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.black,
                border: Border(
                  top: BorderSide(
                    color: AppColors.gold.withOpacity(0.4),
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.to(() => CartView());
                      },
                      child: const Text("View Cart"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                         Get.to(() => CartView());
                      },
                      child: const Text("Book Pickup"),
                    ),
                  ),
                ],
              ),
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
      padding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.grey),
          ),
        ),
      ],
    );
  }
}
