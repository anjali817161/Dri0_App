import 'package:dri0_app/app/bottomNavbar/bottom_navbar.dart';
import 'package:dri0_app/app/modules/cart/view/cart_view.dart';
import 'package:dri0_app/app/modules/home/view/home_view.dart';
import 'package:dri0_app/app/modules/orders/view/orders_view.dart';
import 'package:dri0_app/app/services/widget/service_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_theme.dart';
import '../controller/services_controller.dart';

class ServicesView extends StatefulWidget {
  const ServicesView({super.key});

  @override
  State<ServicesView> createState() => _ServicesViewState();
}

class _ServicesViewState extends State<ServicesView> {
  int _currentIndex = 1; // Services is index 1

  @override
  Widget build(BuildContext context) {
    final ServicesController controller = Get.put(ServicesController());
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Our Services"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(() => GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: controller.services.map((service) => GlossyServiceCard(
                  title: service['title'] as String,
                  icon: service['icon'] as IconData,
                  onTap: () => Get.toNamed('/vendors', arguments: service['title']),
                )).toList(),
              )),
        ),
      ),
      // bottomNavigationBar: AppBottomNav(
      //   currentIndex: _currentIndex,
      //   onTap: (index) {
      //     setState(() => _currentIndex = index);
      //     switch (index) {
      //       case 0:
      //         Get.offAll(() => const HomeView());
      //         break;
      //       case 1:
      //         // Stay on services
      //         break;
      //       case 2:
      //         Get.to(() => const CartView());
      //         break;
      //       case 3:
      //         Get.to(() => const OrderTrackingPage());
      //         break;
      //     }
      //   },
      // ),
    );
  }
}
