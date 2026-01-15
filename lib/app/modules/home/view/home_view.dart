import 'dart:ui';
import 'package:dri0_app/app/bottomNavbar/bottom_navbar.dart';
import 'package:dri0_app/app/modules/location/view/location_view.dart';
import 'package:dri0_app/app/modules/profile/view/profile_view.dart';
import 'package:dri0_app/app/modules/vendors_services/view/vendor_services_view.dart';
import 'package:dri0_app/app/services/widget/quick_chip.dart';
import 'package:dri0_app/app/services/widget/service_card.dart';
import 'package:dri0_app/app/services/widget/vendor_card.dart';
import 'package:dri0_app/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../cart/view/cart_view.dart';
import '../../orders/view/orders_view.dart';
import '../../services/view/services_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentIndex = 0;

  final services = [
  {"title": "Dry\nClean", "icon": Icons.local_laundry_service},
  {"title": "Laundry", "icon": Icons.cleaning_services},
  {"title": "Press &\nIron", "icon": Icons.iron},
  {"title": "Car\nWash", "icon": Icons.local_car_wash},
  {"title": "Sofa\nClean", "icon": Icons.chair_alt},
];


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 📍 LOCATION + PROFILE ROW
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Get.to(() => const MapView()),
                      child: _glassContainer(
                        child: Row(
                          children: [
                            const Icon(Icons.location_on),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Delivering to your location",
                                style: theme.textTheme.titleMedium
                                    ?.copyWith(color: AppColors.gold),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const Icon(Icons.keyboard_arrow_down),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    decoration: BoxDecoration(
                      border: Border(bottom: BorderSide(color: AppColors.gold.withOpacity(.6))),
                    ),
                    child: GestureDetector(
                      onTap: () => Get.to(() => const ProfileView()),
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.gold,
                        child: const Icon(Icons.person, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// 🔍 SEARCH BAR
              TextField(
                style: theme.textTheme.titleMedium,
                decoration: const InputDecoration(
                  hintText: "Search services or vendors",
                  prefixIcon: Icon(Icons.search),
                ),
              ),

              const SizedBox(height: 18),

              /// ⚡ QUICK FILTERS
              SizedBox(
  height: 38,
  child: ListView(
    scrollDirection: Axis.horizontal,
    children: [
      QuickChip(label: "Fast Delivery", selected: true),
      QuickChip(label: "Top Rated"),
      QuickChip(label: "Near Me"),
      QuickChip(label: "Premium"),
    ],
  ),
),


              const SizedBox(height: 26),

              /// 🧺 SERVICES
              Text("Our Services", style: theme.textTheme.headlineLarge),
              const SizedBox(height: 14),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: services.map((service) => GlossyServiceCard(
                  title: service['title'] as String,
                  icon: service['icon'] as IconData,
                  onTap: () => Get.to(() => ServiceVendorListView(serviceName: service['title'] as String,)),
                )).toList(),
              ),

              const SizedBox(height: 28),

              /// 🌟 OFFER BANNER
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [
                      AppColors.gold.withOpacity(.9),
                      AppColors.darkGold,
                    ],
                  ),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.local_offer, color: Colors.black, size: 28),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "Flat 20% OFF on First Order\nLuxury Care Guaranteed",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// 🏪 NEARBY VENDORS
              Text("Nearby Vendors", style: theme.textTheme.headlineLarge),
              const SizedBox(height: 14),

              SizedBox(
                height: 170,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children:  [
                    PremiumVendorCard(
                        name: "Gold Cleaners",
                        rating: "4.8",
                        distance: "1.2 km"),
                    PremiumVendorCard(
                        name: "Royal Laundry",
                        rating: "4.6",
                        distance: "2.1 km"),
                    PremiumVendorCard(
                        name: "Premium Wash",
                        rating: "4.7",
                        distance: "1.8 km"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),


    );
  }

  /// 🌫 GLASS CONTAINER
  Widget _glassContainer({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border(bottom: BorderSide(color: AppColors.gold.withOpacity(.6))),
          ),
          child: child,
        ),
      ),
    );
  }
}
