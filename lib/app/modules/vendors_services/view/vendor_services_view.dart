import 'package:dri0_app/app/modules/vendors_services/controller/vendors_services_controller.dart';
import 'package:dri0_app/app/modules/vendors_services/widget/premium_vendor_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_theme.dart';

class ServiceVendorListView extends StatelessWidget {
  final String serviceName;

  const ServiceVendorListView({
    super.key,
    required this.serviceName,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(ServiceVendorController(serviceName));

    return Scaffold(
      appBar: AppBar(
        title: Text(serviceName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 🔍 FILTER ROW
            Row(
              children: [
                _FilterChip(label: "Sort"),
                _FilterChip(label: "Rating"),
                _FilterChip(label: "Distance"),
                _FilterChip(label: "Price"),
              ],
            ),

            const SizedBox(height: 16),

            /// 🏪 VENDOR LIST
            Expanded(
              child: Obx(
                () => ListView.builder(
                  itemCount: controller.vendors.length,
                  itemBuilder: (_, index) {
                    final vendor = controller.vendors[index];
                    return VendorListCard(
                      name: vendor["name"],
                      rating: vendor["rating"].toString(),
                      distance: vendor["distance"],
                      price: vendor["price"],
                      isOpen: vendor["open"],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _FilterChip extends StatelessWidget {
  final String label;

  const _FilterChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withOpacity(0.6)),
        color: Colors.white.withOpacity(0.05),
      ),
      child: Text(
        label,
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: AppColors.white),
      ),
    );
  }
}
